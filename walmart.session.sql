DROP TABLE IF EXISTS Walmart_Sales;

CREATE TABLE IF NOT EXISTS Walmart_Sales (
  Store INT,
  weekly_Date VARCHAR(255),
  Weekly_Sales FLOAT,
  Isholiday VARCHAR(255),
  Temperature FLOAT,
  Fuel_Price FLOAT,
  CPI FLOAT,
  Unemployment FLOAT,
  Season VARCHAR(255),
  Year INT,
  Day INT,
  Month INT,
  Month_Name VARCHAR(255)
  );

COPY Walmart_Sales(Store, weekly_Date, Weekly_Sales, Isholiday, Temperature, Fuel_Price, CPI, Unemployment, Season, Year, Day, Month, Month_Name)
FROM 'D:\job\Projects\Walmart_sales\New_Walmart_Sales_Cleaned.csv'
DELIMITER ','
CSV HEADER;

SELECT * FROM Walmart_Sales;

SELECT * FROM Walmart_Sales
WHERE Store = 1
AND Year = 2010
ORDER BY weekly_Date;

SELECT weekly_Sales, Temperature, Fuel_Price, CPI, Unemployment FROM Walmart_Sales
WHERE Store = 1
AND Year = 2010
ORDER BY weekly_Date;

SELECT Store, SUM(weekly_Sales) AS Total_Sales, AVG(Temperature) AS Avg_Temperature, AVG(Fuel_Price) AS Avg_Fuel_Price, AVG(CPI) AS Avg_CPI, AVG(Unemployment) AS Avg_Unemployment
FROM Walmart_Sales
GROUP BY Store
ORDER BY Total_Sales DESC;

