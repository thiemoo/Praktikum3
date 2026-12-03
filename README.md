# Datenbanken – Praktikum 3

SQL-Abfragen auf einer Lieferanten-Teile-Projekt-Datenbank in SQLite.
Praktikum im Modul Datenbanken, Wirtschaftsinformatik, HAW Landshut (WS 2026/27).

## Schema

- `lieferant(lnummer, lname, jahreink, stadt)`
- `teil(tnummer, tname, gewicht, farbe, stadt)`
- `projekt(pnummer, pname, budget, stadt)`
- `lpt(ln, tn, pn, menge)` – welcher Lieferant liefert welches Teil an welches Projekt

## Dateien

| Datei | Inhalt |
|---|---|
| `creates.sql` | Tabellen anlegen |
| `inserts.sql` | Testdaten |
| `init.txt` | Einstellungen für die SQLite-Konsole |
| `Aufgabe3.sql` | Meine Lösungen zu den Aufgaben 1–12 |

## Starten

```
sqlite3 praktikum3.db
```

```
.read init.txt
.read creates.sql
.read inserts.sql
```

Danach die Abfragen aus `Aufgabe3.sql` einzeln ausführen.

## Was drin vorkommt

- Joins (Komma-Schreibweise und `JOIN ... ON`) und Subselects mit `IN`
- `GROUP BY` mit `HAVING`, Aggregatfunktionen
- `UNION`, `NOT IN`
- `ALL`-Vergleiche, die SQLite nicht kann, über `MAX`/`MIN` gelöst
- `INSERT ... SELECT`, `UPDATE`, `DELETE`
- Foreign Keys (`PRAGMA foreign_keys = true`)

## Hinweis

Die Aufgaben 9–11 verändern die Datenbank, und am Ende der Datei werden alle Tabellen gelöscht.
Also nicht die ganze Datei auf einmal ausführen. Die Datenbank lässt sich aber jederzeit
mit `creates.sql` und `inserts.sql` neu aufbauen.
