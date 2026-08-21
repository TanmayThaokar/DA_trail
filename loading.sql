

-- =============================================================
-- 1. Create Schema
-- =============================================================

CREATE SCHEMA IF NOT EXISTS gold;



-- =============================================================
-- 2. Create Customer Dimension Table
-- =============================================================

CREATE TABLE IF NOT EXISTS gold.dim_customers (
    customer_key      INTEGER,
    customer_id       INTEGER,
    customer_number   VARCHAR(50),
    first_name        VARCHAR(50),
    last_name         VARCHAR(50),
    country           VARCHAR(50),
    marital_status    VARCHAR(50),
    gender            VARCHAR(50),
    birthdate         DATE,
    create_date       DATE
);


-- =============================================================
-- 3. Create Product Dimension Table
-- =============================================================

CREATE TABLE IF NOT EXISTS gold.dim_products (
    product_key       INTEGER,
    product_id        INTEGER,
    product_number    VARCHAR(50),
    product_name      VARCHAR(50),
    category_id       VARCHAR(50),
    category          VARCHAR(50),
    subcategory       VARCHAR(50),
    maintenance      VARCHAR(50),
    cost              INTEGER,
    product_line      VARCHAR(50),
    start_date        DATE
);


-- =============================================================
-- 4. Create Sales Fact Table
-- =============================================================

CREATE TABLE IF NOT EXISTS gold.fact_sales (
    order_number      VARCHAR(50),
    product_key       INTEGER,
    customer_key      INTEGER,
    order_date        DATE,
    shipping_date     DATE,
    due_date          DATE,
    sales_amount      INTEGER,
    quantity          SMALLINT,
    price             INTEGER
);


-- =============================================================
-- 5. Clear Existing Data
-- =============================================================
-- This allows you to reload the CSV files later without
-- creating duplicate data.

TRUNCATE TABLE gold.dim_customers;

TRUNCATE TABLE gold.dim_products;

TRUNCATE TABLE gold.fact_sales;



-- =============================================================
-- 6. Check That Tables Were Created
-- =============================================================

SELECT *
FROM gold.dim_customers
LIMIT 5;

SELECT *
FROM gold.dim_products
LIMIT 5;

SELECT *
FROM gold.fact_sales
LIMIT 5;

SELECT * FROM gold.fact_sales LIMIT 10;
