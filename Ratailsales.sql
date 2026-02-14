CREATE DATABASE sales_analysis;
use sales_analysis;
CREATE TABLE retailsale (
transactions_id INT PRIMARY KEY,
sale_date DATE,
sale_time TIME,
customer_id INT,
gender VARCHAR (90),
age	INT,
category VARCHAR(90),
quantiy INT,
price_per_unit FLOAT,
cogs	FLOAT,
total_sale FLOAT);

SELECT * FROM retailsale ;

-- 0.1 Count the number of row
SELECT COUNT(*) FROM retailsale;
-- 1987

-- 0.2 We will find the null values
SELECT * FROM retailsale
WHERE transactions_id IS NULL
OR
sale_date IS NULL OR	
sale_time IS NULL OR
customer_id IS NULL OR	
gender IS NULL OR
age IS NULL OR
category IS NULL OR	
quantiy	IS NULL OR
price_per_unit IS NULL OR	
cogs IS NULL OR
total_sale IS NULL
;
-- NO ROW HAVE NULL VALUES


-- 0.3 IF THERE WERE NULL VALUES 
/*
 DELETE FROM retailsale
WHERE transactions_id IS NULL
OR
sale_date IS NULL OR	
sale_time IS NULL OR
customer_id IS NULL OR	
gender IS NULL OR
age IS NULL OR
category IS NULL OR	
quantiy	IS NULL OR
price_per_unit IS NULL OR	
cogs IS NULL OR
total_sale IS NULL ; */

-- DATA EXPLORATION COMPLETING THE TASK ON DATA BY THE FOLLOWING QUESTIONS 

-- 1. HOW MANY UNIQUE CUSTOMERS WE HAVE 

SELECT count( DISTINCT(CUSTOMER_ID)) FROM retailsale;
-- 155

-- for category
SELECT count( DISTINCT(Category)) FROM retailsale;
-- 3

--  Data Analysis & Business Key Problems & Answers
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing'
--   and the quantity sold is more than 10 in the month of Nov-2022
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)
-- Q.11 Maximum sale of each month of each category 



-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05

SELECT *  FROM retailsale
where sale_date = '2022-11-05';

/* Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing'
 and the quantity sold is more than 3 in the month of nov-2022 */

SELECT * FROM retailsale
where category = 'clothing' AND
month(sale_date) = 11  AND
year(sale_date) = 2022 AND 
quantiy > 3 ;

  -- total count 
  SELECT count(*) FROM retailsale
where category = 'clothing' AND
month(sale_date) = 11  AND
year(sale_date) = 2022 AND 
quantiy > 3 ;
-- 17

-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.

SELECT category, sum(total_sale), 
count(quantiy) as total_orders
from retailsale
group by 1 order by total_orders;

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.

select ROUND( avg(age),1) from retailsale
where category = 'beauty';

 -- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
SELECT * FROM retailsale
WHERE total_sale >1000;

/* Q.6 Write a SQL query to find the total number of 
transactions (transactions_id) made by each gender in each category.*/

SELECT category, gender, count(transactions_id) as total_trans from retailsale
group by category, gender 
ORDER BY category, total_trans desc;

/* Q.7 Write a SQL query to calculate the average sale for each month.
Find out best selling month in each year */

SELECT YEAR(sale_date) as years,
MONTH(sale_date) as monthly, 
ROUND(avg(total_sale),2) as avg_sale_by_month,
sum(total_sale),
COUNT(sale_date) AS no_of_sales_in_a_month

From retailsale 
GROUP BY 1,2
ORDER BY 1,2;

-- 11. Maximum sale of each month of each category
SELECT YEAR(sale_date) as years,
MONTH(sale_date) as monthly, category,
MAX(total_sale) as max_sale_month
From retailsale 
GROUP BY 1,2,3
ORDER BY 1,2,3;

-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales

SELECT customer_id as TOP_CUSTOMERS, SUM(total_sale) 
FROM retailsale GROUP BY 1
order by  2 DESC 
LIMIT 5;
-- 3,1,5,2,4

-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.

SELECT COUNT(DISTINCT(customer_id)),
category
FROM retailsale
GROUP BY category
;
-- 141 FOR BEAUTY, 149 FOR C, 144 FOR ELEC


/*Q.10 Write a SQL query to create each shift and number of orders 
(Example Morning <=12, Afternoon Between 12 & 17, Evening >17) */

SELECT HOUR(sale_time) <=12 as morning,
HOUR(sale_time)between 12 AND 17 as afternoon,
HOUR (sale_time) >17 AS Evening, 
SUM(quantiy) FROM retailsale
GROUP BY 1,2,3;

 -- morning = 1411, afternoon = 817, eve = 2696, morning and afternoon = 71
 
 -- Q.10.2 By creating shift columns 
 
 WITH hourly_sale AS (
 SELECT *,
 CASE 
 WHEN hour(sale_time)<12 THEN 'morning'
 WHEN HOUR(sale_time) BETWEEN 12 AND 17 THEN 'afternoon'
 ELSE  'evening'
 END AS shift
 FROM retailsale) 
 
 -- NOW hourly_sale is a new table
 
 SELECT  count(shift) AS Total_sales, shift
 FROM hourly_sale
GROUP BY shift;
 -- 1062 eve, 548 morn, 377 afternoon
 
 -- FINISHED SQL CODE AND PROJECT
 
 

















 














