-- Renault service-centre project
-- Note: The workbook data is illustrative/simulated, not actual customer activity.

-- 1. Confirm the imported tables and their row counts.
SHOW TABLES FROM renault_service_project;

SELECT COUNT(*) AS demand_records
FROM renault_service_project.service_demand;

SELECT COUNT(*) AS monthly_cost_records
FROM renault_service_project.monthly_costs;


-- 2. Count willingness responses and calculate each response's share.
SELECT
    Willing_to_Use_Local_Centre,
    COUNT(*) AS record_count,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM renault_service_project.service_demand),
        1
    ) AS percentage
FROM renault_service_project.service_demand
GROUP BY Willing_to_Use_Local_Centre
ORDER BY record_count DESC;


-- 3. Compare Yes responses across customer areas.
SELECT
    Customer_Area,
    COUNT(*) AS total_records,
    SUM(
        CASE
            WHEN Willing_to_Use_Local_Centre = 'Yes' THEN 1
            ELSE 0
        END
    ) AS yes_records,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN Willing_to_Use_Local_Centre = 'Yes' THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        1
    ) AS yes_percentage
FROM renault_service_project.service_demand
GROUP BY Customer_Area
ORDER BY yes_percentage DESC;


-- 4. Summarize estimated visits, revenue, and contribution by service type.
-- Contribution is estimated per service, so multiply it by estimated visits.
SELECT
    Service_Requirement,
    COUNT(*) AS record_count,
    SUM(Estimated_Visits_Per_Year) AS estimated_annual_visits,
    SUM(Potential_Annual_Revenue_INR) AS estimated_potential_revenue_INR,
    SUM(Estimated_Contribution_INR * Estimated_Visits_Per_Year)
        AS estimated_annual_contribution_INR
FROM renault_service_project.service_demand
GROUP BY Service_Requirement
ORDER BY estimated_annual_visits DESC;


-- 5. Summarize the workbook's cost assumptions.
SELECT
    SUM(Total_Fixed_Operating_Cost_INR) AS annual_fixed_operating_cost_INR,
    SUM(Initial_Setup_Cost_INR) AS setup_cost_INR
FROM renault_service_project.monthly_costs;


-- 6. Summarize estimated annual visits and contribution by willingness.
SELECT
    Willing_to_Use_Local_Centre,
    COUNT(*) AS record_count,
    SUM(Estimated_Visits_Per_Year) AS estimated_annual_visits,
    SUM(Estimated_Contribution_INR * Estimated_Visits_Per_Year)
        AS estimated_annual_contribution_INR
FROM renault_service_project.service_demand
GROUP BY Willing_to_Use_Local_Centre
ORDER BY record_count DESC;
















