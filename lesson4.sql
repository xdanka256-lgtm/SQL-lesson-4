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
  (10, 'Omar', 'South', 'Tablet', NULL,     '2026-02-03');
  
ALTER TABLE sales
ADD COLUMN tier TEXT;
UPDATE sales
SET tier = 
	CASE 
		WHEN amount > 1000 THEN 'high'
		ELSE 'low'
	END;

SELECT id,rep_name,product,amount,tier,tax
FROM sales;

ALTER TABLE sales
ADD COLUMN tax REAL DEFAULT 0;
UPDATE sales 
SET tax = amount*0.07
WHERE amount IS NOT NULL;

ALTER TABLE sales
RENAME TO sales_backup;

ALTER TABLE sales_backup 
RENAME TO sales;

ALTER TABLE sales
RENAME COLUMN product TO item;

ALTER TABLE sales 
DROP COLUMMN teir;

PRAGMA table_info(sales);
