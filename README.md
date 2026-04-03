# 🛒 SQL Retail Analytics Project

## 📌 Overview

This project simulates a real-world retail business scenario and demonstrates end-to-end data analysis using SQL.

It covers the complete workflow:
➡ Data Creation
➡ Data Cleaning & Transformation
➡ Data Analysis
➡ Advanced SQL Analytics

A total of **100+ SQL queries** were written to extract meaningful business insights.

---

## 🎯 Objectives

* Analyze retail sales performance
* Identify high-value customers and top-performing stores
* Perform customer segmentation for business decisions
* Generate actionable insights using SQL

---

## 🗂️ Database Schema

The project consists of 4 main tables:

* **customers** → Customer details
* **stores** → Store information (CMR, SR, Lucky)
* **products** → Product categories (Electronics, Fashion, Grocery, Home)
* **sales** → Transaction-level data

✔ Total Records: **1000+ transactions**
✔ Data generated using **DBMS_RANDOM**

---

## ⚙️ Tech Stack

* SQL (Oracle)
* Data Analysis
* Relational Database Concepts

---

## 🔹 Data Transformation (Views)

To improve data quality and simplify analysis, a cleaned dataset was created using a SQL view:

### ✅ `sales_clean`

Features:

* Replaced NULL values in `discount` using `NVL`
* Replaced NULL values in `quantity`
* Created a new column **revenue = amount - discount**
* Prepared data for downstream analysis

```sql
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
```

---

## 📊 Key Features

### 🔸 Data Understanding

* Total transactions, revenue, customers
* Average order value & discounts
* Store-wise & category-wise performance

---

### 🔸 Data Cleaning

* Handled NULL values using `NVL` & `COALESCE`
* Created derived columns (net revenue)
* Identified missing data patterns

---

### 🔸 Filtering & Conditions

* Last 30 days sales analysis
* High-value transactions
* Category & store-specific filtering

---

### 🔸 Aggregation (GROUP BY)

* Revenue by store, category, and customer
* Monthly & daily trends
* Transaction counts

---

### 🔸 HAVING Clause

* Identified top-performing customers & stores
* Filtered high-revenue segments

---

### 🔸 CASE WHEN (Segmentation)

* Customer segmentation (High / Medium / Low)
* Store performance classification
* Sales buckets and discount flags

---

### 🔸 Joins (Multi-table Analysis)

* Combined customer, store, and product data
* Generated cross-dimensional insights

---

### 🔸 Window Functions

* Ranking customers and stores
* Running totals & cumulative revenue
* LAG / LEAD for trend analysis

---

### 🔸 NTILE (Segmentation)

* Top 25% vs Bottom 25% customers
* Marketing segments (Premium, Gold, Silver, Basic)

---

### 🔸 FIRST_VALUE / LAST_VALUE

* Best vs worst sales comparison
* Gap analysis

---

### 🔸 Date-Based Analysis

* Daily & monthly revenue trends
* Weekend sales insights
* Sales growth analysis
* Inactive & repeat customers

---

## 📈 Sample Business Insights

* Identified **top revenue-generating customers**
* Segmented customers for **targeted marketing**
* Analyzed **store and category performance**
* Tracked **sales growth trends over time**

---

## 📁 Project Structure

```
SQL-Retail-Analytics/
│── setup.sql      👈 (tables + data + view)
│── queries.sql
│── README.md
│── Retail industry project documentation.docx
---

## 🎓 Learning Outcomes

* Strong SQL fundamentals
* Real-world problem solving using SQL
* Hands-on experience with:

  * Joins & Aggregations
  * Window Functions
  * Data Cleaning Techniques
  * Business Analytics

---

## 🚀 Future Enhancements

* Build dashboard using Power BI / Tableau
* Optimize queries for performance
* Use real-world retail dataset

