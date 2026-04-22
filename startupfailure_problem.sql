use startupfailure_problem;
create table startups (
funding int primary key,
survival_years varchar(100),
industry varchar(100),
success int,
team_size varchar(100),
growth varchar(100),
country varchar(100)
);
insert into startups values
(10000,'5years','health care','1','20','high','india'),
(200000,'10years','fintech','0','80','low','france'),
(300000,'15years','Ecommerce','1','30','medium','usa'),
(40000,'20years','software','0','40','high','japan'),
(520000,'25years','fintech','1','80','low','uk'),
(490000,'30years','health care','0','90','medium','india'),
(600000,'35years','social media','1','100','high','india');

/*funding vs survival years*/
select funding,
avg(survival_years) as avg_survival_years
from startups
group by funding;

/*industry vs success rate*/
select industry,
count(*) as total_startups,
sum(success) as success_startups,
sum(success)*1.0/count(*) as success_rate
from startups
group by industry;

/*team size vs growth*/
select team_size,
avg(growth)as avg_growth
from startups
group by team_size;

/*country vs succes rate*/
select country,
count(*) as total_startups,
sum(success) as success_startups,
sum(success)*1.0/count(*)as success_rate
from startups
group by country;
















