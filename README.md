# Práctica de SQL con Chinook Database

Ejercicios progresivos de SQL (básico → intermedio → avanzado) usando la base de datos [Chinook](https://github.com/lerocha/chinook-database), que simula una tienda de música digital.

## Contenido

El archivo [`chinook-queries.sql`](./chinook-queries.sql) incluye 9 ejercicios, cada uno resolviendo una pregunta de negocio distinta:

| # | Pregunta de negocio | Conceptos aplicados |
|---|---|---|
| 1 | ¿Qué clientes son de Brasil? | `SELECT`, `WHERE` |
| 2 | ¿Cuáles son las 10 canciones más largas? | `ORDER BY`, columnas calculadas |
| 3 | ¿Cuántos álbumes tiene cada artista? | `JOIN`, `GROUP BY`, `COUNT` |
| 4 | ¿Cuánto se facturó por país? | `GROUP BY`, `SUM` |
| 5 | ¿Qué género musical genera más ingresos? | `JOIN` doble, `SUM` de una expresión |
| 6 | ¿Qué clientes gastaron más de $40? | `HAVING` vs `WHERE` |
| 7 | ¿Qué empleado generó más ventas a través de sus clientes? | `JOIN` triple |
| 8 | Ranking de clientes por gasto, dentro de cada país | Funciones de ventana (`RANK() OVER PARTITION BY`) |
| 9 | Clasificación de facturas (Alta/Media/Baja) | `CASE WHEN` |

## Herramienta usada

DB Browser for SQLite, sobre el archivo `Chinook_Sqlite.sqlite`.

## Notas

Cada query resuelve una pregunta concreta que un Data Analyst podría necesitar responder en un contexto real: segmentación de clientes, rendimiento por categoría, rankings comparativos y clasificación de transacciones.
