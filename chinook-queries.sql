-- ============================================================
-- Práctica de SQL con Chinook Database
-- Ejercicios progresivos: básico -> intermedio -> avanzado
-- ============================================================

-- Ejercicio 1: Clientes de Brasil
SELECT FirstName, LastName, City, Country
FROM Customer
WHERE Country = 'Brazil';


-- Ejercicio 2: Las 10 canciones más largas (con duración en minutos)
SELECT Name, Milliseconds,
       ROUND(Milliseconds / 60000.0, 2) AS Minutos
FROM Track
ORDER BY Milliseconds DESC
LIMIT 10;


-- Ejercicio 3: Número de álbumes por artista
SELECT Artist.Name, COUNT(Album.AlbumId) AS NumeroDeAlbumes
FROM Artist
JOIN Album ON Artist.ArtistId = Album.ArtistId
GROUP BY Artist.Name
ORDER BY NumeroDeAlbumes DESC;


-- Ejercicio 3b (práctica extra): Número de canciones por género
SELECT Genre.Name, COUNT(Track.TrackId) AS NumeroDeCanciones
FROM Track
JOIN Genre ON Track.GenreId = Genre.GenreId
GROUP BY Genre.Name
ORDER BY NumeroDeCanciones DESC;


-- Ejercicio 4: Total facturado por país
SELECT BillingCountry, SUM(Total) AS TotalFacturado
FROM Invoice
GROUP BY BillingCountry
ORDER BY TotalFacturado DESC;


-- Ejercicio 5: Género musical que más ingresos genera
SELECT Genre.Name, SUM(InvoiceLine.UnitPrice * InvoiceLine.Quantity) AS TotalIngresos
FROM InvoiceLine
JOIN Track ON InvoiceLine.TrackId = Track.TrackId
JOIN Genre ON Track.GenreId = Genre.GenreId
GROUP BY Genre.Name
ORDER BY TotalIngresos DESC;


-- Ejercicio 6: Clientes que han gastado más de $40 en total
SELECT Customer.FirstName, Customer.LastName, SUM(Invoice.Total) AS TotalGastado
FROM Customer
JOIN Invoice ON Customer.CustomerId = Invoice.CustomerId
GROUP BY Customer.CustomerId
HAVING SUM(Invoice.Total) > 40
ORDER BY TotalGastado DESC;


-- Ejercicio 7: Empleado que más ventas ha generado (a través de sus clientes asignados)
SELECT Employee.FirstName, Employee.LastName, SUM(Invoice.Total) AS TotalVentas
FROM Employee
JOIN Customer ON Employee.EmployeeId = Customer.SupportRepId
JOIN Invoice ON Customer.CustomerId = Invoice.CustomerId
GROUP BY Employee.EmployeeId
ORDER BY TotalVentas DESC;


-- Ejercicio 8: Ranking de clientes por gasto total, dentro de su propio país
SELECT Customer.FirstName, Customer.LastName, Customer.Country,
       SUM(Invoice.Total) AS TotalGastado,
       RANK() OVER (PARTITION BY Customer.Country ORDER BY SUM(Invoice.Total) DESC) AS Ranking
FROM Customer
JOIN Invoice ON Customer.CustomerId = Invoice.CustomerId
GROUP BY Customer.CustomerId, Customer.Country
ORDER BY Customer.Country, Ranking;


-- Ejercicio 9: Clasificación de facturas por monto (Alta / Media / Baja)
SELECT InvoiceId, Total,
       CASE
           WHEN Total >= 10 THEN 'Alta'
           WHEN Total >= 5 THEN 'Media'
           ELSE 'Baja'
       END AS Categoria
FROM Invoice
ORDER BY Total DESC;
