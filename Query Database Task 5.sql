SELECT
  t.Date AS order_date,
  c.CategoryName AS category_name,
  p.ProdName AS product_name,
  p.Price AS product_price,
  t.Quantity AS order_qty,
  (p.Price * t.Quantity) AS total_sales,
  cust.CustomerEmail AS cust_email,
  cust.CustomerCity AS cust_city
FROM `project-0b480e14-82a9-4ef6-9bc.BI_VIX.Tabel_Orders` t
JOIN `project-0b480e14-82a9-4ef6-9bc.BI_VIX.Tabel_Products` p ON t.ProdNumber = p.ProdNumber
JOIN `project-0b480e14-82a9-4ef6-9bc.BI_VIX.Tabel_ProductCategory` c ON p.Category = c.CategoryID
JOIN `project-0b480e14-82a9-4ef6-9bc.BI_VIX.Tabel_Customers` cust ON t.CustomerID = cust.CustomerID
ORDER BY order_date ASC;
