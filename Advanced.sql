--1. Use COALESCE to show revenue per rep — replace any NULL total with 0
SELECT
	rep_name				as name,
	COALESCE(sum(amount),0)	as revenue
FROM sales
GROUP by rep_name
ORDER by revenue;

--2. Show average amount per product, rounded to 2 decimal places, sorted highest first
SELECT
	product								as product_name,
	round(COALESCE(avg(amount),0), 2)	as revenue
FROM sales
GROUP by product_name
ORDER by revenue DESC;


--3. For each rep show: total sales, count of Phone sales, count of sales above 1000
SELECT 
    rep_name,
    COUNT(*) AS total_sales,
    COUNT(CASE WHEN product = 'Phone' THEN 1 END) AS phone_sales,
    COUNT(CASE WHEN amount > 1000 THEN 1 END) AS sales_above_1000
FROM sales
GROUP BY rep_name;
;

--4. Write the "Mistake 1" query (non-grouped column) — observe the result, then fix it
SELECT rep_name, sale_date,
       SUM(amount)
FROM sales
GROUP BY rep_name;
---------------fixed--------------------
SELECT rep_name,
       SUM(amount)
FROM sales
GROUP BY rep_name;

--5. Build the full report from Query 4: COALESCE + ROUND + COUNT(CASE WHEN) + HAVING + ORDER BY alias
SELECT
  rep_name,
  COUNT(*) AS total_sales,
  COUNT(CASE WHEN product = 'Laptop' THEN 1 END) AS laptops,
  COALESCE(ROUND(SUM(amount), 2), 0) AS revenue,
  COALESCE(ROUND(AVG(amount), 2), 0) AS avg_sale
FROM sales
GROUP BY rep_name
HAVING COUNT(*) >= 2
ORDER BY revenue DESC;
