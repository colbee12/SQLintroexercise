-- find all products

 SELECT * from products;

-- find all products that cost $1400

SELECT Name,Price FROM products
WHERE Price = 1400.00;

-- find all products that cost $11.99 or $13.99

SELECT Name,Price FROM products
WHERE Price = 11.99 OR price = 13.99
ORDER BY Price ASC;

-- find all products that do NOT cost 11.99 - using NOT

SELECT * FROM products
WHERE NOT Price = 11.99
ORDER BY price ASC;

-- find all products and sort them by price from greatest to least

SELECT * FROM products
ORDER BY Price DESC;

-- find all employees who don't have a middle initial

SELECT * FROM employees
WHERE MiddleInitial IS NULL;


-- find distinct product prices

SELECT DISTINCT Price FROM Products
ORDER BY Price ASC;

-- find all employees whose first name starts with the letter ‘j’

SELECT FirstName,LastName FROM employees
Where FirstName LIKE "j%";

-- find all Macbooks

SELECT Name,Price FROM products
WHERE Name LIKE "mac%";

-- find all products that are on sale

SELECT Name,OnSale FROM products
WHERE OnSale = 1;

-- find the average price of all products

SELECT AVG(Price) AS Avrage_Price FROM products;

-- find all Geek Squad employees who don't have a middle initial

SELECT FirstName,MiddleInitial,LastName,Title FROM employees
WHERE MiddleInitial IS NULL 
AND Title LIKE "%geek%";

-- find all products from the products table whose stock level is in the range -- of 500 to 1200. Order by Price from least to greatest. Hint: Use the between keyword

SELECT Name,Price,StockLevel FROM products
WHERE StockLevel BETWEEN 500 AND 1200
ORDER BY Price ASC;
