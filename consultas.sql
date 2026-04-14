-- Ventas totales
SELECT sum (total) As ventas_totales FROM ventas;

-- Categorías más vendidas
SELECT Categoria_Producto, sum(total)  FROM ventas GROUP by Categoria_Producto ORDER by total DESC;

-- Clientes frecuentes
SELECT Cliente_ID,count(*)  As frecuencia, sum(total) As total_compras FROM ventas GROUP by Cliente_ID ORDER by frecuencia DESC;

-- Clientes frecuentes
SELECT strftime('%m', Fecha) As mes, count(*) As total_ventas FROM ventas GROUP by mes order by total_ventas DESC;