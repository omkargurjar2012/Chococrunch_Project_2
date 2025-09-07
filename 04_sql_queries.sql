-- Example SQL Queries for ChocoCrunch Project

-- Product Info: Count products per brand
SELECT brand, COUNT(*) as product_count FROM product_info GROUP BY brand ORDER BY product_count DESC LIMIT 10;

-- Nutrient Info: Top 10 products with highest calories
SELECT product_code, energy_kcal FROM nutrient_info ORDER BY energy_kcal DESC LIMIT 10;

-- Derived Metrics: Count products per calorie category
SELECT calorie_category, COUNT(*) FROM derived_metrics GROUP BY calorie_category;

-- Join Query: Top 5 brands with most High Calorie products
SELECT pi.brand, COUNT(*) as count_high_calorie
FROM product_info pi
JOIN derived_metrics dm ON pi.product_code = dm.product_code
WHERE dm.calorie_category = 'High'
GROUP BY pi.brand
ORDER BY count_high_calorie DESC
LIMIT 5;
