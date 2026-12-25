--Which teams have the highest and lowest total payrolls?
select Top (1) Sum(price_in_cr) AS 'Total Payroll', Team 
from IPLPlayers
group by Team 
order by 'Total Payroll' DESC;

select Top (1) Sum(price_in_cr) AS 'Total Payroll', Team 
from IPLPlayers
group by Team 
order by 'Total Payroll' ASC


--What is the average player payout for each team?
select AVG(price_in_cr) as 'Average player price', Team
from IPLPlayers
group by Team;

--Which teams concentrate their budget on a few high-priced stars versus spreading spend evenly across the roster?
select Player, Price_in_cr, Team
from IPLPlayers
order by Team, Price_in_cr DESC;

--How many players does each team carry?
select Team, Count(*) as 'Player_Count' 
from IPLPlayers
group by Team;

--Which player Role commands the highest average price across the entire league?
select DISTINCT Role
from IPLPlayers;

select Avg(Price_in_cr) as 'Avg_price_AllRounder'
from IPLPlayers
where role = 'All-rounder';

select Avg(Price_in_cr) as 'Avg_price_Batter'
from IPLPlayers
where role = 'Batter';

select Avg(Price_in_cr) as 'Avg_price_Batter_Wicketkeeper'
from IPLPlayers
where role = 'Batter/Wicketkeeper';

select Avg(Price_in_cr) as 'Avg_price_Bowler'
from IPLPlayers
where role = 'Bowler';

--Which role shows the widest price gap between the highest-paid and lowest-paid players?
select Role, Max(Price_in_cr) - Min(Price_in_cr) as 'Price_gap'
from IPLPlayers
group by Role;

--Who are the top three highest-paid players within each role?
select DISTINCT role
from IPLPlayers;

select Top 3 Player
from IPLPlayers
where role = 'All-Rounder'
order by Price_in_cr DESC;

select Top 3 Player
from IPLPlayers
where role = 'Batter'
order by Price_in_cr DESC;

select Top 3 Player
from IPLPlayers
where role = 'Batter/Wicketkeeper'
order by Price_in_cr DESC;

select Top 3 Player
from IPLPlayers
where role = 'Bowler'
order by Price_in_cr DESC;
