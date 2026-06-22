
-- GLOBAL LAYOFFS EXPLORATORY DATA ANALYSIS


-- View dataset
SELECT *
FROM layoffs_staging2;


-- Maximum layoffs and percentage laid off


SELECT MAX(total_laid_off) AS Max_Total_Laid_Off,
       MAX(percentage_laid_off) AS Max_Percentage_Laid_Off
FROM layoffs_staging2;



-- Companies with 100% layoffs


SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY total_laid_off DESC;



-- Total layoffs by company


SELECT company,
       SUM(total_laid_off) AS Total_Laid_Off
FROM layoffs_staging2
GROUP BY company
ORDER BY Total_Laid_Off DESC;



-- Date range of dataset


SELECT MIN(date) AS Start_Date,
       MAX(date) AS End_Date
FROM layoffs_staging2;



-- Total layoffs by industry


SELECT industry,
       SUM(total_laid_off) AS Total_Laid_Off
FROM layoffs_staging2
GROUP BY industry
ORDER BY Total_Laid_Off DESC;



-- Total layoffs by country


SELECT country,
       SUM(total_laid_off) AS Total_Laid_Off
FROM layoffs_staging2
GROUP BY country
ORDER BY Total_Laid_Off DESC;



-- Total layoffs by year


SELECT YEAR(date) AS Years,
       SUM(total_laid_off) AS Total_Laid_Off
FROM layoffs_staging2
GROUP BY Years
ORDER BY Years;



-- Total layoffs by stage


SELECT stage,
       SUM(total_laid_off) AS Total_Laid_Off
FROM layoffs_staging2
GROUP BY stage
ORDER BY Total_Laid_Off DESC;



-- Total layoffs by month


SELECT SUBSTRING(date,1,7) AS Month,
       SUM(total_laid_off) AS Total_Laid_Off
FROM layoffs_staging2
GROUP BY Month
ORDER BY Month;


-- Rolling total layoffs by month


WITH Rolling_Total AS
(
SELECT SUBSTRING(date,1,7) AS Month,
       SUM(total_laid_off) AS Total_Laid_Off
FROM layoffs_staging2
GROUP BY Month
)
SELECT Month,
       Total_Laid_Off,
       SUM(Total_Laid_Off) OVER(ORDER BY Month) AS Rolling_Total
FROM Rolling_Total;



-- Total layoffs by company and year


SELECT company,
       YEAR(date) AS Years,
       SUM(total_laid_off) AS Total_Laid_Off
FROM layoffs_staging2
GROUP BY company, Years
ORDER BY Years, Total_Laid_Off DESC;


-- Top 5 companies with highest layoffs each year


WITH Company_Year AS
(
SELECT company,
       YEAR(date) AS Years,
       SUM(total_laid_off) AS Total_Laid_Off
FROM layoffs_staging2
GROUP BY company, Years
),
Company_Year_Rank AS
(
SELECT *,
       DENSE_RANK() OVER(
       PARTITION BY Years
       ORDER BY Total_Laid_Off DESC
       ) AS Ranking
FROM Company_Year
)
SELECT *
FROM Company_Year_Rank
WHERE Ranking <= 5;


-- Top countries with highest layoffs

SELECT country,
       SUM(total_laid_off) AS Total_Laid_Off
FROM layoffs_staging2
GROUP BY country
ORDER BY Total_Laid_Off DESC
LIMIT 10;



-- Top industries with highest layoffs


SELECT industry,
       SUM(total_laid_off) AS Total_Laid_Off
FROM layoffs_staging2
GROUP BY industry
ORDER BY Total_Laid_Off DESC
LIMIT 10;


-- Top 10 companies with highest layoffs overall

SELECT company,
       SUM(total_laid_off) AS Total_Laid_Off
FROM layoffs_staging2
GROUP BY company
ORDER BY Total_Laid_Off DESC
LIMIT 10;
