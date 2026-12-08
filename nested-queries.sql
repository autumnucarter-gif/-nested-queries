-- 1. Product names for the most expensive
SELECT ProductName
FROM products
WHERE UnitPrice = (
SELECT MAX(UnitPrice)
FROM products);


-- 2. Order ID, shipping name, and shipping addres for order shipped "Fed Shipping"
SELECT OrderID, ShipName, ShipAddress
FROM orders
WHERE ShipVia = (
SELECT ShipperID
FROM shippers
WHERE CompanyName = 'Federal Shipping');


-- 3.   Order IDs of orders that have "Sasquatch Ale"
SELECT OrderID 
FROM `order details` 
WHERE ProductID = ( 
SELECT ProductID 
FROM products 
WHERE ProductName = 'Sasquatch Ale' );