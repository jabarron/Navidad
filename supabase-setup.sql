-- =============================================================
--  Intercambio Navideño · configuración de Supabase
--  Pega TODO este archivo en Supabase → SQL Editor → "Run".
--  Se puede correr más de una vez sin problema.
-- =============================================================

-- 1) Tablas -----------------------------------------------------

create table if not exists public.people (
  id          uuid primary key default gen_random_uuid(),
  name        text not null check (char_length(name) between 1 and 60),
  color_index int  not null default 0,
  created_at  timestamptz not null default now()
);

create table if not exists public.wishes (
  id          uuid primary key default gen_random_uuid(),
  person_id   uuid not null references public.people(id) on delete cascade,
  link        text check (link is null or char_length(link) <= 2000),
  description text check (description is null or char_length(description) <= 500),
  photo_path  text,
  bought      boolean not null default false,
  created_at  timestamptz not null default now()
);

create index if not exists wishes_person_idx on public.wishes(person_id);

-- 2) Permisos abiertos (sin contraseñas: todos pueden ver y editar) ---

alter table public.people enable row level security;
alter table public.wishes enable row level security;

drop policy if exists "todos people" on public.people;
create policy "todos people" on public.people
  for all to anon, authenticated using (true) with check (true);

drop policy if exists "todos wishes" on public.wishes;
create policy "todos wishes" on public.wishes
  for all to anon, authenticated using (true) with check (true);

grant select, insert, update, delete on public.people to anon, authenticated;
grant select, insert, update, delete on public.wishes to anon, authenticated;

-- 3) Fotos (bucket público "fotos") --------------------------------

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('fotos', 'fotos', true, 5242880, array['image/jpeg','image/png','image/webp'])
on conflict (id) do update
  set public = true,
      file_size_limit = 5242880,
      allowed_mime_types = array['image/jpeg','image/png','image/webp'];

drop policy if exists "fotos ver"    on storage.objects;
drop policy if exists "fotos subir"  on storage.objects;
drop policy if exists "fotos borrar" on storage.objects;

create policy "fotos ver" on storage.objects
  for select to anon, authenticated using (bucket_id = 'fotos');
create policy "fotos subir" on storage.objects
  for insert to anon, authenticated with check (bucket_id = 'fotos');
create policy "fotos borrar" on storage.objects
  for delete to anon, authenticated using (bucket_id = 'fotos');

-- 4) Cambios en vivo (para que todos vean lo nuevo sin recargar) -----

do $$
begin
  begin
    alter publication supabase_realtime add table public.people;
  exception when duplicate_object then null;
  end;
  begin
    alter publication supabase_realtime add table public.wishes;
  exception when duplicate_object then null;
  end;
end $$;
