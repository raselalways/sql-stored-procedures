
### Prozeduren in SQL agentur Datenbank ###

# Prozeduren können eine Abfolge von SQL-Anweisungen zusammenfassen
# Prozeduren können Parameter haben, aber keinen Rückgabewert mit RETURN
# Prozeduren können SQL-Anweisungen wie SELECT, INSERT, UPDATE, ... ausführen

# mit Datenbank verbinden
USE agentur;

# ggf. Prozeduren löschen
DROP PROCEDURE IF EXISTS my_mitarbeiter;
DROP PROCEDURE IF EXISTS my_mitarbeiter_abteilung;

# Anweisungsende bestimmen
DELIMITER //

# Prozedur für Ausgabe aller Mitarbeiter
CREATE PROCEDURE my_mitarbeiter()
BEGIN

	SELECT * FROM mitarbeiter ORDER BY AbtNr, Name;

END
//

# Prozedur für Ausgabe der Mitarbeiter einer Abteilung
CREATE PROCEDURE my_mitarbeiter_abteilung(abteilungs_name VARCHAR(30))
BEGIN

	SELECT a.AbtNr, a.`Name` AS Abteilung, m.MNr, m.`Name`, m.Vorname, m.GebDat, m.Telefon, m.KPI, m.Grundgehalt
	FROM mitarbeiter AS m
	JOIN abteilung AS a ON a.AbtNr = m.AbtNr
	WHERE a.`Name` = abteilungs_name	
	ORDER BY m.`Name`, m.Vorname;

END
//



