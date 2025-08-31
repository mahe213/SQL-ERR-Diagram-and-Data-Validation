-- assignment 1
select * from hero_battles;
select * from hero_battles where num_enemies in (1,2,10,12);
 
 
select count(num_enemies) from hero_battles ;
select avg(num_enemies) as avg_enemies from hero_battles group by name;
select avg(num_enemies), max(num_enemies)from hero_battles group by name;

select * from heroes_information;

select concat("this battle occured at 14", hour(date), "o'clock,")from hero_battles;

select race, avg(weight), avg(height) from heroes_information where height or weight = 100 group by race;

select name, outcome from hero_battles;


-- assignment 2
select * from super_hero_powers;
select name, gender from heroes_information inner join super_hero_powers hero_names where gender = 'female';

select * from heroes_information order by weight desc;

select * from hero_battles where name like 'a%'
union
select * from hero_battles where name like '%a'
union
select * from hero_battles where name like 'c%';

select name, max(weight) from heroes_information where weight = 900 group by name;


-- assignment 3
create temporary table battle (name char(20), battle_outcome integer);
select race, avg(weight) from heroes_information where weight > 400 group by race;
select name, battle_outcome from battle;

create view publisher as
select * from heroes_information where publisher = 'marvel comics' and height > (select avg (height) from heroes_information);

select * from publisher;
select num_enemies, avg(height) as avg_height from heroes_information inner join hero_battles height where gender = 'female' group by num_enemies ;

select concat("this battle occured at 14", hour(date), "o'clock,")from hero_battles;


