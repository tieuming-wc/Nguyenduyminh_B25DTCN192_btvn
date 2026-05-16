
CREATE TABLE Stores (
    StoreID INT PRIMARY KEY,
    StoreName NVARCHAR(255)
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName NVARCHAR(255)
);

CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    SaleDate DATE,
    StoreID INT,
    CustomerID INT,
    TotalAmount DECIMAL(18, 2),
    FOREIGN KEY (StoreID) REFERENCES Stores(StoreID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE SalesDetails (
    SaleDetailID INT PRIMARY KEY,
    SaleID INT,
    ProductID INT, 
    Quantity INT,
    UnitPrice DECIMAL(18, 2),
    FOREIGN KEY (SaleID) REFERENCES Sales(SaleID)
);


-- Top 3 cửa hàng có doanh thu cao nhất quý hiện tại (Quý 2/2026)
SELECT 
    s.StoreName, 
    SUM(sa.TotalAmount) AS TotalRevenue
FROM Sales sa
JOIN Stores s ON sa.StoreID = s.StoreID
WHERE sa.SaleDate >= '2026-04-01' AND sa.SaleDate <= '2026-06-30'
GROUP BY s.StoreName
ORDER BY TotalRevenue DESC
LIMIT 3;


-- Tỷ lệ đóng góp của từng sản phẩm tại cửa hàng số 5 (Năm ngoái - 2025)
SELECT 
    sd.ProductID,
    SUM(sd.Quantity * sd.UnitPrice) AS ProductRevenue,
    (SUM(sd.Quantity * sd.UnitPrice) * 100.0) / 
        (SELECT SUM(TotalAmount) 
         FROM Sales 
         WHERE StoreID = 5 AND SaleDate >= '2025-01-01' AND SaleDate <= '2025-12-31') AS ContributionPercentage
FROM SalesDetails sd
JOIN Sales sa ON sd.SaleID = sa.SaleID
WHERE sa.StoreID = 5 AND sa.SaleDate >= '2025-01-01' AND sa.SaleDate <= '2025-12-31'
GROUP BY sd.ProductID;


-- Khách hàng chi tiêu > 10,000 trong năm 2024
SELECT c.CustomerID, c.CustomerName, 
       COUNT(sa.SaleID) AS TotalOrders, 
       SUM(sa.TotalAmount) AS TotalSpent
FROM Sales sa
JOIN Customers c ON sa.CustomerID = c.CustomerID
WHERE sa.SaleDate >= '2024-01-01' AND sa.SaleDate <= '2024-12-31'
GROUP BY c.CustomerID, c.CustomerName
HAVING SUM(sa.TotalAmount) > 10000
ORDER BY TotalSpent DESC;