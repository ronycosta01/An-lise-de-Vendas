USE AdventureWorksDW2022
GO

SELECT 
	FIS.UnitPrice,
	DD.FullDateAlternateKey,
	DP.EnglishProductName,
	DPC.EnglishProductCategoryName,
	DST.SalesTerritoryCountry, 
	DST.SalesTerritoryGroup
FROM
	FactInternetSales AS FIS
LEFT JOIN
	DimDate AS DD ON FIS.OrderDateKey = DD.DateKey
LEFT JOIN
	DimSalesTerritory AS DST ON FIS.SalesTerritoryKey = DST.SalesTerritoryKey
LEFT JOIN
	DimProduct AS DP ON FIS.ProductKey = DP.ProductKey
LEFT JOIN
	DimProductSubcategory AS DPS ON DP.ProductSubcategoryKey = DPS.ProductSubcategoryKey
LEFT JOIN
	DimProductCategory AS DPC ON DPC.ProductCategoryKey = DPS.ProductCategoryKey
GO





