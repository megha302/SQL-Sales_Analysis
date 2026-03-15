CREATE TABLE customers (
customer_id INT PRIMARY KEY,
customer_name VARCHAR(50),
region VARCHAR(50)
);

CREATE TABLE orders (
order_id INT PRIMARY KEY,
customer_id INT,
product_name VARCHAR(100),
category VARCHAR(50),
sales INT
);

INSERT INTO customers VALUES
(1,'Amit','North'),
(2,'Riya','South'),
(3,'Rahul','West'),
(4,'Neha','East');

INSERT INTO orders VALUES
(101,1,'Laptop','Technology',55000),
(102,2,'Printer','Technology',12000),
(103,3,'Chair','Furniture',8000),
(104,4,'Notebook','Office Supplies',500),
(105,1,'Desk','Furniture',15000);

SELECT c.customer_name, SUM(o.sales) AS total_sales
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name;

SELECT c.customer_name, SUM(o.sales) AS total_sales
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name;


SELECT category, SUM(sales) AS total_sales
FROM orders
GROUP BY category;

SELECT c.customer_name, SUM(o.sales) AS total_sales
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING SUM(o.sales) > 10000;

SELECT product_name, SUM(sales) AS total_sales
FROM orders
GROUP BY product_name
ORDER BY total_sales DESC;

SELECT c.region, SUM(o.sales) AS total_sales
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.region;

RESULTS:

**Schema (MySQL v5.7)**

    CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    region VARCHAR(50)
    );
    
    CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    sales INT
    );

---

**Query #1**

    INSERT INTO customers VALUES
    (1,'Amit','North'),
    (2,'Riya','South'),
    (3,'Rahul','West'),
    (4,'Neha','East');

There are no results to be displayed.

---
**Query #2**

    INSERT INTO orders VALUES
    (101,1,'Laptop','Technology',55000),
    (102,2,'Printer','Technology',12000),
    (103,3,'Chair','Furniture',8000),
    (104,4,'Notebook','Office Supplies',500),
    (105,1,'Desk','Furniture',15000);

There are no results to be displayed.

---
**Query #3**

    SELECT c.customer_name, SUM(o.sales) AS total_sales
    FROM customers c
    JOIN orders o
    ON c.customer_id = o.customer_id
    GROUP BY c.customer_name;

| customer_name | total_sales |
| ------------- | ----------- |
| Amit          | 70000       |
| Neha          | 500         |
| Rahul         | 8000        |
| Riya          | 12000       |

---
**Query #4**

    SELECT c.customer_name, SUM(o.sales) AS total_sales
    FROM customers c
    JOIN orders o
    ON c.customer_id = o.customer_id
    GROUP BY c.customer_name;

| customer_name | total_sales |
| ------------- | ----------- |
| Amit          | 70000       |
| Neha          | 500         |
| Rahul         | 8000        |
| Riya          | 12000       |

---
**Query #5**

    SELECT category, SUM(sales) AS total_sales
    FROM orders
    GROUP BY category;

| category        | total_sales |
| --------------- | ----------- |
| Furniture       | 23000       |
| Office Supplies | 500         |
| Technology      | 67000       |

---
**Query #6**

    SELECT c.customer_name, SUM(o.sales) AS total_sales
    FROM customers c
    JOIN orders o
    ON c.customer_id = o.customer_id
    GROUP BY c.customer_name
    HAVING SUM(o.sales) > 10000;

| customer_name | total_sales |
| ------------- | ----------- |
| Amit          | 70000       |
| Riya          | 12000       |

---
**Query #7**

    SELECT product_name, SUM(sales) AS total_sales
    FROM orders
    GROUP BY product_name
    ORDER BY total_sales DESC;

| product_name | total_sales |
| ------------ | ----------- |
| Laptop       | 55000       |
| Desk         | 15000       |
| Printer      | 12000       |
| Chair        | 8000        |
| Notebook     | 500         |

---
**Query #8**

    SELECT c.region, SUM(o.sales) AS total_sales
    FROM customers c
    JOIN orders o
    ON c.customer_id = o.customer_id
    GROUP BY c.region;

| region | total_sales |
| ------ | ----------- |
| East   | 500         |
| North  | 70000       |
| South  | 12000       |
| West   | 8000        |

---

[View on DB Fiddle](https://www.db-fiddle.com/)
