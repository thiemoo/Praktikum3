-- Praktikum 3 Datenbanken

PRAGMA foreign_keys = true;


-- 1. Die Teilenummern für Teile, die durch einen Lieferanten aus Landshut geliefert werden
--    (bitte drei Lösungen: 2 Join-Notationen und ein geschachteltes Select).

-- Problem, lpt steht in ln, Stadt nur in lieferant, Lösung: Join oder Subselect, um die Stadt zu bekommen.

-- 1a) -- Join-Notation mit Komma
select distinct tn
from lpt, lieferant
where ln = lnummer and lieferant.stadt = 'Landshut'
order by tn;

-- 1b) -- Join-Notation mit Join
select distinct tn
from lpt join lieferant on ln = lnummer
where lieferant.stadt = 'Landshut'
order by tn;

-- 1c) -- geschachteltes Select
select distinct tn
from lpt
where ln in (select lnummer from lieferant where stadt = 'Landshut')
order by tn;


-- 2. Die Teilenamen für Teile, die mit einer Menge von durchschnittlich mehr als 1000 geliefert werden.
-- Problem: lpt hat die Spalte menge, teil hat die Spalte tname, Lösung: Join oder Subselect, um die Menge zu bekommen.
select tname
from teil join lpt on tnummer = tn
group by tname
having avg(menge) > 1000;


-- 3. Alle Städte mit mindestens einem Lieferanten oder Projekt. 
--    UNION entfernt Duplikate
-- Problem: lieferant hat die Spalte stadt, projekt hat die Spalte stadt, Lösung: UNION
select stadt from lieferant
union
select stadt from projekt;


-- 4. Die Namen der Lieferanten mit einem Jahreseinkommen, das höher ist als das Jahreseinkommen
--    des Lieferanten 'Zymi', absteigend geordnet nach den Namen.
-- Problem: lieferant hat die Spalten lname und jahreink, Lösung: Subselect, um das Jahreseinkommen von Zymi zu bekommen.
select lname
from lieferant
where jahreink > (select jahreink from lieferant where lname = 'Zymi')
order by lname desc;


-- 5. Die Namen der Lieferanten, die in Städten wohnen, deren Name alphabetisch:
--    • hinter 'Landshut' steht (eine Anfrage),
--    • hinter den Namen aller Städte steht, in denen Projekte laufen (eine weitere Anfrage).
--    Jeweils geordnet nach den Lieferantennamen.

-- 5a) '>' vergleicht Strings alphabetisch, nicht numerisch
select lname
from lieferant
where stadt > 'Landshut'
order by lname;

-- 5b) max(stadt) liefert den alphabetisch letzten Stadtnamen, der in der Tabelle projekt vorkommt.
select lname
from lieferant
where stadt > (select max(stadt) from projekt)
order by lname;


-- 6. Die Namen der Projekte, deren Budget kleiner ist als das Jahreseinkommen jedes Lieferanten,
--    jeweils geordnet nach Projektnamen.
-- Problem: projekt hat die Spalten pname und budget, lieferant hat die Spalte jahreink, Lösung: Subselect, um das minimale Jahreseinkommen zu bekommen.
select pname
from projekt
where budget < (select min(jahreink) from lieferant)
order by pname;


-- 7. Die Namen der Teile, die in Städten hergestellt werden, aus denen weder Lieferanten liefern
--    noch in denen Projekte laufen.
-- Problem: teil hat die Spalte stadt, lieferant hat die Spalte stadt, projekt hat die Spalte stadt, Lösung: NOT IN mit Subselects
select tname
from teil
where stadt not in (select stadt from lieferant)
and stadt not in (select stadt from projekt);


-- 8. Für alle Teile, die eine von zwei Farben, red oder green, haben und mit einer Gesamtmenge
--    von mehr als 2000 geliefert werden, holen Sie aus der Datenbank heraus:
--    • die Teilenummer,
--    • sein Gewicht und seine Farbe,
--    • die maximale Menge, mit der dieses Teil geliefert wird, geordnet nach Teilnummer.
-- Problem: teil hat die Spalten tnummer, gewicht, farbe, lpt hat die Spalten tn, menge, Lösung: Join und Group By mit Having
select tnummer, gewicht, farbe, max(menge)
from teil join lpt on tnummer = tn
where farbe = 'red' or farbe = 'green'
group by tnummer, gewicht, farbe
having sum(menge) > 2000
order by tnummer;


-- 9. Alle Lieferanten-Teile-Projekt-Beziehungen, die sich auf
--    das Projekt mit der Nummer 3 beziehen, ohne die Menge der Teile, die geliefert wird.
--    die Tabelle lpt hat die Spalten ln, tn, pn, menge. Wir wollen nur ln, tn, pn für pn=3.
-- Problem
create table lpt3 (
   ln int,
   tn int,
   pn int,
   primary key (ln, tn, pn)
);
-- die Tabelle lpt3 ist eine neue Tabelle, die wir hier erstellen, um die Lieferanten-Teile-Projekt-Beziehungen für das Projekt mit der Nummer 3 zu speichern.
insert into lpt3
select ln, tn, pn from lpt where pn = 3;

select * from lpt3;


-- 10. Für alle Teile mit der Farbe red: Setzen der Stadt auf den Sitz des Lieferanten Jones.
-- Jones liefert nur Teile der Farbe red, daher ist die Bedingung farbe = 'red' ausreichend.
update teil
set stadt = (select stadt from lieferant where lname = 'Jones')
where farbe = 'red';


-- 11. Löschen aller Lieferanten-Teile-Projekt-Beziehungen, die sich auf Lieferanten der Stadt
--     Landshut, beziehen.
-- die Tabelle lpt hat die Spalten ln, tn, pn, menge. Wir wollen alle Zeilen löschen, bei denen ln in der Menge der Lieferanten aus Landshut ist.
delete from lpt
where ln in (select lnummer from lieferant where stadt = 'Landshut');


-- 12. Löschen aller Lieferanten (geht das?) - nur ausführen wenn Sie die Datenbank zerschiessen wollen.
-- geht nicht: FOREIGN KEY constraint failed
-- delete from lieferant;



drop table if exists lpt3;
drop table if exists lpt;
drop table if exists teil;
drop table if exists projekt;
drop table if exists lieferant;