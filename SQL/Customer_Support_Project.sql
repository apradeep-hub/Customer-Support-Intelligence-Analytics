Create Database customersupportdb;
use customersupportdb;
show databases;
describe customer_tickets;
select count(*) as Total_Tickets
from customer_tickets;
select ticket_id, count(*) as Duplicate_count
from customer_tickets group by ticket_id
having count(*)>1;

SELECT
    SUM(Ticket_ID IS NULL) AS Missing_Ticket_ID,
    SUM(Customer_ID IS NULL) AS Missing_Customer_ID,
    SUM(Agent_Name IS NULL) AS Missing_Agent,
    SUM(Channel IS NULL) AS Missing_Channel,
    SUM(Issue_Type IS NULL) AS Missing_Issue,
    SUM(Ticket_Date IS NULL) AS Missing_Date,
    SUM(CSAT_Score IS NULL) AS Missing_CSAT
FROM customer_tickets;

SELECT
    ROUND(AVG(Resolution_Time_Hours), 2)
    AS Average_Resolution_Time
FROM customer_tickets;

SELECT
    ROUND(AVG(CSAT_Score), 2)
    AS Average_CSAT
FROM customer_tickets;

SELECT
    COUNT(*) AS Total_Escalations
FROM customer_tickets
WHERE Escalated = 'Yes';

SELECT
    Channel,
    COUNT(*) AS Total_Tickets
FROM customer_tickets
GROUP BY Channel
ORDER BY Total_Tickets DESC;

select issue_type , count(*) as Total_Tickets
from customer_tickets
group by issue_type
order by Total_Tickets DESC;

select  Agent_Name , 
count(*) as Total_Tickets, 
round(avg(Resolution_Time_Hours),2) as Avg_Resolution_Hours, 
round(avg(CSAT_Score),2) as Avg_CSAT_Score
from customer_tickets
group by Agent_Name
order by Total_Tickets DESC;


SELECT
    Agent_Name,
    COUNT(*) AS Total_Tickets,
    SUM(CASE
        WHEN Escalated = 'Yes' THEN 1
        ELSE 0
    END) AS Total_Escalations,
    ROUND(
        SUM(CASE
            WHEN Escalated = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Escalation_Rate_Percent
FROM customer_tickets
GROUP BY Agent_Name
ORDER BY Escalation_Rate_Percent DESC;


SELECT
    MONTH(Ticket_Date) AS Month_Number,
    MONTHNAME(Ticket_Date) AS Month_Name,
    COUNT(*) AS Total_Tickets
FROM customer_tickets
GROUP BY
    MONTH(Ticket_Date),
    MONTHNAME(Ticket_Date)
ORDER BY Total_tickets desc;

SELECT
    Ticket_Status,
    COUNT(*) AS Total_Tickets,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM customer_tickets),
        2
    ) AS Percentage
FROM customer_tickets
GROUP BY Ticket_Status
ORDER BY Total_Tickets DESC;

SELECT
    MONTH(Ticket_Date) AS Month_Number,
    MONTHNAME(Ticket_Date) AS Month_Name,
    COUNT(*) AS Total_Tickets,
    SUM(
        CASE
            WHEN Escalated = 'Yes' THEN 1
            ELSE 0
        END
    ) AS Total_Escalations,
    ROUND(
        SUM(
            CASE
                WHEN Escalated = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Escalation_Rate
FROM customer_tickets
GROUP BY
    MONTH(Ticket_Date),
    MONTHNAME(Ticket_Date)
ORDER BY Month_Number;

SELECT
    Channel,
    COUNT(*) AS Total_Tickets,
    ROUND(AVG(Resolution_Time_Hours), 2)
        AS Avg_Resolution_Hours,
    ROUND(AVG(CSAT_Score), 2)
        AS Avg_CSAT,
    SUM(CASE
        WHEN Escalated = 'Yes' THEN 1
        ELSE 0
    END) AS Total_Escalations,
    ROUND(
        SUM(CASE
            WHEN Escalated = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Escalation_Rate
FROM customer_tickets
GROUP BY Channel
ORDER BY Total_Tickets DESC;

SELECT
    Repeat_Customer,
    COUNT(*) AS Total_Tickets,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM customer_tickets),
        2
    ) AS Ticket_Percentage,
    ROUND(AVG(CSAT_Score), 2) AS Average_CSAT,
    ROUND(AVG(Resolution_Time_Hours), 2)
        AS Average_Resolution_Hours
FROM customer_tickets
GROUP BY Repeat_Customer
ORDER BY Total_Tickets DESC;


SELECT
    Issue_Type,
    COUNT(*) AS Total_Tickets,
    ROUND(AVG(Resolution_Time_Hours), 2)
        AS Average_Resolution_Hours,
    ROUND(AVG(CSAT_Score), 2)
        AS Average_CSAT,
    SUM(CASE
        WHEN Escalated = 'Yes' THEN 1
        ELSE 0
    END) AS Total_Escalations,
    ROUND(
        SUM(CASE
            WHEN Escalated = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Escalation_Rate
FROM customer_tickets
GROUP BY Issue_Type
ORDER BY Average_Resolution_Hours DESC;


SELECT
    Priority,
    COUNT(*) AS Total_Tickets,
    ROUND(AVG(First_Response_Time_Min), 2)
        AS Avg_First_Response_Min,
    ROUND(AVG(Resolution_Time_Hours), 2)
        AS Avg_Resolution_Hours,
    ROUND(AVG(CSAT_Score), 2)
        AS Avg_CSAT,
    SUM(CASE
        WHEN Escalated = 'Yes' THEN 1
        ELSE 0
    END) AS Total_Escalations
FROM customer_tickets
GROUP BY Priority
ORDER BY Total_Tickets DESC;

SELECT
    Region,
    COUNT(*) AS Total_Tickets,
    ROUND(AVG(Resolution_Time_Hours), 2)
        AS Avg_Resolution_Hours,
    ROUND(AVG(CSAT_Score), 2)
        AS Avg_CSAT,
    SUM(CASE
        WHEN Escalated = 'Yes' THEN 1
        ELSE 0
    END) AS Total_Escalations,
    ROUND(
        SUM(CASE
            WHEN Escalated = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Escalation_Rate
FROM customer_tickets
GROUP BY Region
ORDER BY Total_Tickets DESC;

SELECT
    Resolution_Type,
    COUNT(*) AS Total_Tickets,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM customer_tickets),
        2
    ) AS Ticket_Percentage,
    ROUND(AVG(Resolution_Time_Hours), 2)
        AS Avg_Resolution_Hours,
    ROUND(AVG(CSAT_Score), 2)
        AS Avg_CSAT
FROM customer_tickets
GROUP BY Resolution_Type
ORDER BY Total_Tickets DESC;

SELECT
    Ticket_Status,
    Resolution_Type,
    COUNT(*) AS Total_Tickets
FROM customer_tickets
GROUP BY
    Ticket_Status,
    Resolution_Type
ORDER BY
    Ticket_Status,
    Resolution_Type;
    
    
    SELECT
    COUNT(*) AS Total_Tickets,
    SUM(CASE
        WHEN CSAT_Score >= 4 THEN 1
        ELSE 0
    END) AS Satisfied_Tickets,
    ROUND(
        SUM(CASE
            WHEN CSAT_Score >= 4 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Satisfied_Customer_Percentage
FROM customer_tickets;
