--- SQL Retail Analytics Project 
-- 1. Create Tables

CREATE TABLE customers (
customer_id NUMBER, customer_name VARCHAR2(50)
);                           

CREATE TABLE stores (                       
store_id NUMBER,
store_name VARCHAR2(50)
);

CREATE TABLE products (
product_id NUMBER,                      
category VARCHAR2(50)
);

CREATE TABLE sales (
sale_id NUMBER,
customer_id NUMBER,
store_id NUMBER,
product_id NUMBER,
sale_date DATE,
amount NUMBER,
quantity NUMBER,
discount NUMBER
);

-- 2. Insert Data (Auto Generate 1000 Rows)

-- Customers
INSERT INTO customers
SELECT LEVEL, 'Cust_'||LEVEL FROM dual CONNECT BY LEVEL<=50;

-- Stores
INSERT INTO stores VALUES (1,'CMR');
INSERT INTO stores VALUES (2,'SR');
INSERT INTO stores VALUES (3,'Lucky');

-- Products
INSERT INTO products VALUES (1,'Electronics');
INSERT INTO products VALUES (2,'Fashion');
INSERT INTO products VALUES (3,'Grocery');
INSERT INTO products VALUES (4,'Home');

-- Sales (1000 rows)
INSERT INTO sales
SELECT 
LEVEL,
MOD(LEVEL,50)+1,
MOD(LEVEL,3)+1,
MOD(LEVEL,4)+1,
DATE '2025-01-01' + MOD(LEVEL,90),
ROUND(DBMS_RANDOM.VALUE(100,10000)),
MOD(LEVEL,5)+1,
CASE WHEN MOD(LEVEL,4)=0 THEN NULL ELSE ROUND(DBMS_RANDOM.VALUE(10,500)) END
FROM dual
CONNECT BY LEVEL <= 1000;

-- 3. Create View (AFTER data exists)
CREATE OR REPLACE VIEW sales_clean AS
SELECT 
    sale_id,
    customer_id,
    store_id,
    product_id,
    sale_date,
    amount,
    NVL(quantity,1) AS quantity,
    NVL(discount,0) AS discount,
    amount - NVL(discount,0) AS revenue
FROM sales;