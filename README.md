# Solista

Practica solos de guitarra: el mástil te marca qué nota tocar, ajustas el tempo, la app te escucha por el micrófono y al final te puntúa.

App: https://moralesangel.github.io/solista

## Guardar el progreso en la nube (opcional)

Sin configurar nada, los jugadores y sesiones se guardan solo en el navegador. Para tenerlos en todos tus dispositivos:

1. Crea un proyecto gratuito en https://supabase.com.
2. En el proyecto, abre **SQL Editor**, pega el contenido de `supabase-setup.sql` y pulsa **Run**.
3. En **Project Settings > API** (o **Connect**), copia la **Project URL** y la clave **publishable / anon**.
4. Pégalas en `config.js` y haz commit. GitHub Pages se actualiza en un par de minutos.

Los jugadores entran solo con su nombre, sin contraseña: cualquiera con la app puede ver y añadir sesiones, pero no editarlas ni borrarlas.
