# Finanzas de Isabelita: cómo ponerla en marcha

Tardarás unos 20 minutos y solo tienes que hacerlo una vez. Todo es gratis.

Los archivos de esta carpeta son:
- `index.html`: la app.
- `config.js`: aquí pegas los dos datos de tu proyecto de Supabase.
- `supabase.sql`: crea la tabla donde se guardan tus datos.
- `manifest.webmanifest`, `sw.js` y los iconos: sirven para instalarla en el móvil y abrirla sin conexión.

---

## Paso 1: crear la base de datos (Supabase)

1. Entra en **supabase.com**, pulsa **Start your project** y crea una cuenta (puedes usar la de GitHub o tu correo).
2. Pulsa **New project**:
   - Nombre: `finanzas`
   - Database password: inventa una y guárdala (casi nunca la necesitarás).
   - Region: una de Europa, por ejemplo *West EU (Paris)* o *Central EU (Frankfurt)*.
   - Pulsa **Create new project** y espera uno o dos minutos.
3. En el menú de la izquierda abre **SQL Editor** y después **New query**. Abre el archivo `supabase.sql`, copia todo su contenido, pégalo y pulsa **Run**. Debe salir "Success".
4. Crea tu usuario:
   - Ve a **Authentication → Users → Add user → Create new user**.
   - Escribe tu correo y una contraseña. **Marca "Auto Confirm User"** y pulsa crear.
   - Con ese correo y esa contraseña entrarás en la app.
5. Cierra la puerta a otras personas: en **Authentication → Sign In / Providers**, desactiva **"Allow new users to sign up"** y guarda.
6. Copia tus dos datos de conexión. Están en **Project Settings → API** (en algunas versiones, **Project Settings → Data API** y **API Keys**):
   - **Project URL**: algo como `https://abcdxyz.supabase.co`.
   - La clave **anon public** (empieza por `eyJ…`) o la **publishable key** (empieza por `sb_publishable_…`).
   - ⚠️ No uses nunca la clave *service_role* ni la *secret*.

## Paso 2: pegar los datos en `config.js`

Abre `config.js` con cualquier editor de texto (el Bloc de notas sirve) y sustituye los dos textos `PEGA_AQUI…` por la URL y la clave. Deja las comillas. Guarda el archivo.

## Paso 3: publicar la app en internet (GitHub Pages)

1. Entra en **github.com** y crea una cuenta.
2. Pulsa **+ → New repository**:
   - Nombre: `finanzas`
   - Elige **Public**: GitHub Pages es gratis con repositorios públicos. Tus datos no quedan expuestos, porque están en Supabase y protegidos con tu contraseña.
   - Pulsa **Create repository**.
3. En el repositorio, pulsa **uploading an existing file** (o **Add file → Upload files**). Arrastra **todos los archivos de esta carpeta**, ya con `config.js` editado, y pulsa **Commit changes**.
4. Ve a **Settings → Pages**. En *Source* elige **Deploy from a branch**, en *Branch* elige **main** y **/ (root)**, y pulsa **Save**.
5. Espera uno o dos minutos y recarga esa página. Arriba saldrá la dirección de tu app, algo como `https://TU-USUARIO.github.io/finanzas/`.

## Paso 4: instalarla en el móvil

1. Abre esa dirección en el móvil y entra con tu correo y tu contraseña.
2. Instálala como app:
   - **iPhone (Safari):** botón Compartir → **Añadir a pantalla de inicio**.
   - **Android (Chrome):** menú ⋮ → **Instalar app** o **Añadir a pantalla de inicio**.
3. Haz lo mismo en el ordenador si quieres. Los datos son los mismos en todos tus dispositivos.

## Paso 5 (opcional): traer los datos de la versión anterior

1. En la versión de Claude, ve a **Ajustes → Exportar y copia de seguridad → Copiar copia completa**.
2. En la app nueva, ve a **Ajustes → Importar una copia**, pega el texto, pulsa **Importar** y confirma.

---

## Bueno saberlo

- **Sin conexión:** puedes abrir la app y apuntar gastos sin internet. Se guardan en el móvil y se suben solos cuando vuelve la conexión.
- **Copias de seguridad:** en Ajustes tienes **Descargar copia**. Haz una de vez en cuando.
- **Proyectos inactivos:** en el plan gratuito, Supabase pausa los proyectos que pasan una semana sin usarse. Si te pasa, entra en supabase.com y pulsa **Restore project**. No se pierde nada.
- **Si cambias algo de la app** (por ejemplo, una versión nueva que te prepare), basta con volver a subir `index.html` al repositorio de GitHub.
