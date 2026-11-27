# modeloclase

App web para gestionar **profesores, asignaturas, alumnos y matrículas**, construida a partir del modelo entidad-correspondencia de `modelo/modeloclase.json`.

- **Base de datos:** Supabase (PostgreSQL). El esquema está en `sql/esquema.sql`.
- **Publicación:** Cloudflare (Workers con archivos estáticos). La configuración está en `wrangler.jsonc` y la app en `public/`.
- Cada vez que se sube un cambio a la rama `main`, Cloudflare publica la nueva versión automáticamente.

## Estructura

```
modelo/modeloclase.json   Modelo entidad-correspondencia original
sql/esquema.sql           Tablas, claves y restricciones
public/index.html         La app (HTML + CSS + JavaScript)
wrangler.jsonc            Configuración de Cloudflare
```

## Del modelo a las tablas

| Tabla | Clave primaria | Claves foráneas |
|---|---|---|
| profesor (dni, nombre, despacho) | dni | — |
| asignatura (codigo, nombre, creditos, dni_profesor) | codigo | dni_profesor → profesor |
| alumno (dni, nombre, email) | dni | — |
| matricula (codigo_asignatura, dni_alumno, nota, curso) | codigo_asignatura + dni_alumno | → asignatura, → alumno |

- **Imparte (1:N)** se resuelve con la clave foránea `dni_profesor` en `asignatura` (obligatoria).
- **Matrícula (N:M)** se convierte en una tabla propia con sus atributos `nota` y `curso`.
