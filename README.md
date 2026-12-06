# 🎄 Intercambio Navideño

Página sencilla para que la familia ponga sus deseos de regalo (link, descripción o foto) y los demás puedan verlos, copiar links y marcar "Ya lo compré".

## Puesta en marcha (una sola vez)

### 1. Supabase (donde se guardan los datos y fotos)
1. Entra a https://supabase.com, crea una cuenta y un **New project** (cualquier nombre, ej. `navidad`). Guarda la contraseña de la base de datos en algún lado; no la vas a necesitar aquí.
2. Cuando termine de crearse, ve a **SQL Editor → New query**, pega todo el contenido de `supabase-setup.sql` y presiona **Run**. Debe decir "Success".
3. Ve a **Project Settings → API** (o "Data API") y copia:
   - **Project URL** (algo como `https://abcd1234.supabase.co`)
   - **anon public key** (un texto largo que empieza con `eyJ...`; en proyectos nuevos puede llamarse *publishable key* y empezar con `sb_publishable_...`)
4. Pon esos dos valores en `config.js` (o pásaselos a Claude para que lo haga).

### 2. GitHub Pages (el link para la familia)
1. En el repo: **Settings → Pages**.
2. En *Source* elige **Deploy from a branch**, rama **main**, carpeta **/ (root)** → **Save**.
3. En uno o dos minutos la página queda en `https://jabarron.github.io/Navidad/`.

## Notas
- Sin contraseñas: cualquiera con el link puede ver y editar.
- La persona que recibe también ve qué ya se compró (pero no quién lo compró).
- Mientras `config.js` no tenga los datos de Supabase, la página funciona en **modo demostración** (solo guarda en tu navegador).
- Si nadie usa el proyecto de Supabase por varios días, el plan gratis puede pausarlo: entra al panel de Supabase y dale *Restore/Resume*.
- Ideas para v2: sorteo del intercambio.
