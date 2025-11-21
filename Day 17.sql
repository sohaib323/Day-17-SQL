Day 17 (22/11): Subqueries (SELECT and FROM clause)
### Daily Challenge:

**Question:** Create a report showing each service with:
service name, total patients admitted, the difference between their total admissions and the average admissions across all services, 
and a rank indicator ('Above Average', 'Average', 'Below Average').
Order by total patients admitted descending.


select service,sum(patients_admitted) as total_patients_admitted,
case
when sum(patients_admitted)>(select avg(patients_admitted) from services_weekly) then 'Above_average'
when sum(patients_admitted)=(select avg(patients_admitted) from services_weekly) then 'average'
else 'below_average'
end as rank_indicator
from services_weekly
group by service
order by total_patients_admitted;