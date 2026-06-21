-- Q1: Productos únicos
SELECT DISTINCT producto AS ProductoUnico
FROM ventas
ORDER BY producto;

-- Q2: Pedidos Q1 con cantidad > 5
SELECT order_id, fecha, producto, cantidad
FROM ventas
WHERE fecha BETWEEN '2024-01-01' AND '2024-03-31'
  AND cantidad > 5
ORDER BY fecha;

-- Q3: Vendedores con ingreso bruto > 10000
SELECT vendedor, SUM(cantidad * precio_unitario) AS ingreso_bruto_total
FROM ventas
GROUP BY vendedor
HAVING SUM(cantidad * precio_unitario) > 10000;

-- Q4: Resumen por categoría
SELECT categoria,
       COUNT(*) AS total_pedidos,
       SUM(cantidad) AS unidades_vendidas,
       AVG(precio_unitario) AS precio_promedio
FROM ventas
GROUP BY categoria
ORDER BY categoria;

-- Q5: JOIN con tabla vendedores y % cumplimiento de meta
-- Asumimos meta_mensual y calculamos ingreso mensual promedio por vendedor en el semestre
-- Primero crear tabla vendedores (ejecutar antes de esta query):
CREATE TABLE IF NOT EXISTS vendedores (
    vendedor TEXT PRIMARY KEY,
    zona TEXT,
    meta_mensual REAL
);

# Definir e insertar los registros requeridos
valores_vendedores = [
    ('Ana López', 'Norte', 8000),
    ('Carlos Ruiz', 'Sur', 7500),
    ('Luis Mora', 'Norte', 8000),
    ('Maria Torres', 'Centro', 7000)
]

INSERT OR REPLACE INTO vendedores (vendedor, zona, meta_mensual)
VALUES (?, ?, ?);

SELECT v.vendedor,
       v.zona,
       v.meta_mensual,
       SUM(ve.cantidad * ve.precio_unitario * (1 - ve.descuento)) AS ingreso_neto_total,
       ROUND( (SUM(ve.cantidad * ve.precio_unitario * (1 - ve.descuento)) / (v.meta_mensual * 6) ) * 100, 2) AS pct_cumplimiento
FROM vendedores v
LEFT JOIN ventas ve ON v.vendedor = ve.vendedor
GROUP BY v.vendedor
ORDER BY pct_cumplimiento DESC;

-- Q6: Cliente con mayor ingreso total
SELECT cliente_id, SUM(cantidad * precio_unitario * (1 - descuento)) AS ingreso_total
FROM ventas
GROUP BY cliente_id
ORDER BY ingreso_total DESC
LIMIT 1;