Create table if not exists zoo_animal (
    anime_id   integer primary key,
    name       text    not null,
    species    text    not null,
    age_years  integer not null,
    weight_kg  real    not null
);

insert into zoo_animal values (1, 'lion',   'big cat',   5, 190.0);
insert into zoo_animal values (2, 'tiger',   'big cat',   3, 220.0);
insert into zoo_animal values (3, 'elephant',   'pachyderm',  12, 4500.0);
insert into zoo_animal values (4, 'giraffe',   'ungulate',   5, 190.0);
insert into zoo_animal values (5, 'penguin',   'bird',   2, 5.0);
insert into zoo_animal values (6, 'panda',   'bear',   6, 95.0);
insert into zoo_animal values (7, 'cheetah',   'big cat',   4, 55.0);
insert into zoo_animal values (8, 'rhino',   'pachyderm',   9, 2300.0);

select * from zoo_animal;

select species from zoo_animal;

select distinct species from zoo_animal;

select count(distinct species) as unique_species from zoo_animal;

select count(anime_id) as total_animals from zoo_animal;

select count(anime_id) as older_than_5 from zoo_animal where age_years > 5;


select sum(weight_kg) as total_weight_kg from zoo_animal;

select avg(age_years) as avg_age_years from zoo_animal;

SELECT
    count(anime_id)         as total_animals,
    count(distinct species)  as unique_species,
    sum(weight_kg)           as total_weight_kg,
    avg(age_years)           as avg_age_years
from
 zoo_animal;