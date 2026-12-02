insert into products (product_name, belky, jiry, uglevody)
select v.name, v.b, v.j, v.u
from (values
    ('Govyadina', 189, 124, 0),
    ('Sudak', 190, 80, 0),
    ('Maslo', 60, 825, 90),
    ('Mayonez', 31, 670, 26),
    ('Yaica', 127, 115, 7),
    ('Smetana', 26, 300, 28),
    ('Moloko', 28, 32, 47),
    ('Tvorog', 167, 90, 13),
    ('Morkov', 13, 1, 70),
    ('Luk', 17, 0, 95),
    ('Pomidori', 6, 0, 42),
    ('Zelen', 9, 0, 20),
    ('Ris', 70, 6, 773),
    ('Myka', 106, 13, 732),
    ('Yabloki', 4, 0, 113),
    ('Saxar', 0, 0, 998),
    ('Kofe', 127, 36, 9)
) as v(name, b, j, u)
where not exists (select 1 from products p where p.product_name = v.name);

insert into sostav_blud (bludo_id, product_id, ves_bluda)
select b.bludo_id, p.product_id, v.ves
from (values
    ('Pomidori', 100),
    ('Yabloki', 80),
    ('Zelen', 5),
    ('Mayonez', 15)
) as v(name, ves)
join products p on p.product_name = v.name
join bluda b on b.bludo_name = 'Salat letniy'
where not exists (
    select 1 from sostav_blud s
    where s.bludo_id = b.bludo_id and s.product_id = p.product_id
);

insert into sostav_blud (bludo_id, product_id, ves_bluda)
select nb.bludo_id, np.product_id, s.ves
from sostyav_bluda s
join bludo ob on ob.id_bluda = s.id_bluda
join product op on op.id_producta = s.id_producta
join bluda nb on lower(nb.bludo_name) = lower(ob.bludo)
join products np on lower(np.product_name) = lower(op.product)
where not exists (
    select 1 from sostav_blud x
    where x.bludo_id = nb.bludo_id and x.product_id = np.product_id
);
