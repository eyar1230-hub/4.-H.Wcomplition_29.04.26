-- TABLE_CREAT
CREATE TABLE sales (

  id        INTEGER PRIMARY KEY,

  rep_name  TEXT    NOT NULL,

  region    TEXT    NOT NULL,

  product   TEXT    NOT NULL,

  amount    REAL,

  sale_date TEXT    NOT NULL

);



INSERT INTO sales (id, rep_name, region, product, amount, sale_date) VALUES

  (1,  'Dana', 'North', 'Laptop', 1200.00, '2026-01-10'),

  (2,  'Omar', 'South', 'Phone',   650.00,  '2026-01-12'),

  (3,  'Dana', 'North', 'Tablet', NULL,     '2026-01-15'),

  (4,  'Noa',  'East',  'Laptop', 1350.00, '2026-01-18'),

  (5,  'Omar', 'South', 'Laptop', 1100.00, '2026-01-20'),

  (6,  'Dana', 'North', 'Phone',   720.00,  '2026-01-22'),

  (7,  'Noa',  'East',  'Phone',   690.00,  '2026-01-25'),

  (8,  'Liam', 'West',  'Tablet', 480.00,  '2026-01-28'),

  (9,  'Liam', 'West',  'Laptop', 1050.00, '2026-02-01'),

  (10, 'Omar', 'South', 'Tablet', NULL,     '2026-02-03');</sql><sql name="ALTER_TABLE*">--1. Add a TEXT column called tier to the sales table, then fill it: 'high' where amount &gt; 1000, 'low' otherwise

ALTER TABLE sales

ADD COLUMN tier TEXT

;

UPDATE sales

SET tier =

	CASE WHEN amount &gt; 1000 THEN 'hight'

	ELSE 'low'

	END

	;

--2. Add a REAL column called tax with DEFAULT 0, then update it to amount * 0.07 where amount IS NOT NULL

ALTER TABLE sales

ADD COLUMN tax REAL DEFAULT 0

;

UPDATE sales

SET tax = 

	CASE WHEN amount is not NULL 

		THEN amount * 0.07

		ELSE 0.0

		END

	;



--3. Rename the sales table to sales_backup, then rename it back to sales

ALTER TABLE sales

RENAME to sales_backup;



ALTER TABLE sales_backup

RENAME to sales;



--4. Rename the column product to item

ALTER TABLE sales

RENAME COLUMN product to item;



--5. Drop the tier column you created in step 1, then run PRAGMA table_info(sales) to verify it is gone

ALTER TABLE sales

DROP COLUMN tier;



PRAGMA table_info(sales);

</sql><sql name="Advanced *">--1. Use COALESCE to show revenue per rep — replace any NULL total with 0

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

    COUNT(CASE WHEN amount &gt; 1000 THEN 1 END) AS sales_above_1000

FROM sales

GROUP BY rep_name;

;



--4. Write the &quot;Mistake 1&quot; query (non-grouped column) — observe the result, then fix it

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

HAVING COUNT(*) &gt;= 2

ORDER BY revenue DESC;

</sql><current_tab id="2"/></tab_sql></sqlb_project>
