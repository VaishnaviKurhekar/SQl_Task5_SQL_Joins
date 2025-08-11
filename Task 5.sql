-- Task 5: SQL Joins (Inner, Left, Right, Full)
-- Objective: Learn to combine data from multiple tables
-- Tools :DB Browser for SQLite / MySQL Workbench
-- Deliverables: SQL queries using all join types

CREATE TABLE Customers (
  customer_id INTEGER PRIMARY KEY,
  name TEXT,
  city TEXT
);

INSERT INTO Customers VALUES
(1, 'Alice', 'Pune'),
(2, 'Bob', 'Mumbai'),
(3, 'Charlie', 'Delhi');

CREATE TABLE Orders (
  order_id INTEGER PRIMARY KEY,
  customer_id INTEGER,
  product TEXT
);

INSERT INTO Orders VALUES
(101, 1, 'Coffee'),
(102, 2, 'Tea'),
(103, 4, 'Sandwich');

-- INNER JOIN
SELECT Customers.name, Orders.product
FROM Customers
INNER JOIN Orders ON Customers.customer_id = Orders.customer_id;

-- LEFT JOIN
SELECT Customers.name, Orders.product
FROM Customers
LEFT JOIN Orders ON Customers.customer_id = Orders.customer_id;

-- RIGHT JOIN
SELECT Customers.name, Orders.product
FROM Customers
RIGHT JOIN Orders ON Customers.customer_id = Orders.customer_id;

-- FULL OUTER JOIN workaround using UNION
SELECT Customers.name, Orders.product
FROM Customers
LEFT JOIN Orders ON Customers.customer_id = Orders.customer_id

UNION

SELECT Customers.name, Orders.product
FROM Customers
RIGHT JOIN Orders ON Customers.customer_id = Orders.customer_id;