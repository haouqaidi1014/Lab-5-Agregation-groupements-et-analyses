CREATE DATABASE bibliotheque_5;
SELECT DATABASE();
USE bibliotheque_5;
SELECT DATABASE();
SHOW TABLES;


CREATE TABLE AUTEUR(
    id INT PRIMARY KEY,
    nom VARCHAR(100)
);
CREATE TABLE OUVRAGE(
    id INT PRIMARY KEY,
    titre VARCHAR(200),
    disponible BOOLEAN,
    annee_publication INT
);
CREATE TABLE MEMBRE(
    id INT PRIMARY KEY,
    nom VARCHAR(100),
    date_inscription DATE
);
CREATE TABLE AUTEUR_OUVRAGE(
    id_auteur INT,
    id_ouvrage INT,
    PRIMARY KEY(id_auteur,id_ouvrage),
    FOREIGN KEY(id_auteur) REFERENCES AUTEUR(id),
    FOREIGN KEY(id_ouvrage) REFERENCES OUVRAGE(id)
);
CREATE TABLE EMPRUNT(
    id INT PRIMARY KEY,
    id_membre INT,
    id_ouvrage INT,
    date_emprunt DATE,
    date_retour DATE,
    FOREIGN KEY(id_membre) REFERENCES MEMBRE(id),
    FOREIGN KEY(id_ouvrage) REFERENCES OUVRAGE(id)
);
SHOW TABLES;
INSERT INTO AUTEUR VALUES
(1, 'Victor Hugo'),
(2, 'Jules Verne'),
(3, 'Moliere'),
(4, 'Albert Camus'),
(5, 'Emile Zola');
SELECT * FROM AUTEUR;
INSERT INTO OUVRAGE VALUES
(1, 'Les Miserables',TRUE,1862),
(2, 'Le Tour du monde en 80 jours',FALSE,1873),
(3, 'L Avare', TRUE,1668),
(4, 'L Etranger', TRUE,1942),
(5, 'Germinal',FALSE,1885),
(6, 'Notre Dame de Paris',TRUE,1831),
(7, 'Vingt mille lieues sous les mers',TRUE,1870),
(8, 'Le Malade imaginaire',TRUE,1673),
(9, 'La Peste',FALSE,1947),
(10, 'Nana',TRUE,1880),
(11, 'Les Travailleurs de la mer', TRUE, 1866),
(12, 'Voyage au centre de la Terre', TRUE, 1864),
(13, 'Tartuffe', FALSE, 1669),
(14, 'La Chute', TRUE, 1956),
(15, 'Au Bonheur des Dames', TRUE, 1883),
(16, 'Claude Gueux', TRUE, 1834),
(17, 'Michel Strogoff', FALSE, 1876),
(18, 'Le Medecin malgre lui',TRUE,1666),
(19, 'L Oeuvre', TRUE,1886),
(20, 'Les Contemplations',TRUE,1856);
SELECT * FROM OUVRAGE;
INSERT INTO MEMBRE VALUES
(1,'Ahmed','2023-01-10'),
(2,'Sara','2023-02-15'),
(3,'Youssef','2023-03-20'),
(4,'Salma','2023-04-05'),
(5,'Omar','2023-05-12'),
(6,'Imane','2023-06-18'),
(7,'Hamza','2023-07-22'),
(8,'Nour','2023-08-14'),
(9,'Adam','2023-09-09'),
(10,'Lina','2023-10-11');
SELECT * FROM MEMBRE;
INSERT INTO AUTEUR_OUVRAGE VALUES
(1,1), (1,6), (1,11), (1,16), (1,20),(2,2), (2,7), (2,12), (2,17),(3,3), (3,8), (3,13), (3,18),
(4,4), (4,9), (4,14),(5,5), (5,10), (5,15), (5,19);
SELECT * FROM AUTEUR_OUVRAGE;
INSERT INTO EMPRUNT
(id, id_membre, id_ouvrage, date_emprunt, date_retour)
WITH RECURSIVE numeros AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM numeros WHERE n < 50
)
SELECT n,
    MOD(n - 1, 10) + 1,
    MOD(n - 1, 20) + 1,
    DATE_ADD('2023-01-01', INTERVAL n DAY),
    CASE
        WHEN MOD(n, 4) = 0 THEN NULL
        ELSE DATE_ADD(
            DATE_ADD('2023-01-01', INTERVAL n DAY),
            INTERVAL 14 DAY
        )
    END
FROM numeros;
SELECT * FROM EMPRUNT;
SELECT DATABASE();
USE bibliotheque_5;
SELECT DATABASE();
SHOW TABLES;

SELECT * FROM AUTEUR;
SELECT * FROM OUVRAGE;
SELECT * FROM MEMBRE;
SELECT * FROM AUTEUR_OUVRAGE;
SELECT * FROM EMPRUNT;
USE bibliotheque_lab7;

SHOW TABLES;

SELECT COUNT(*) FROM AUTEUR;
SELECT COUNT(*) FROM OUVRAGE;
SELECT COUNT(*) FROM MEMBRE;
SELECT COUNT(*) FROM AUTEUR_OUVRAGE;
SELECT COUNT(*) FROM EMPRUNT;
SELECT COUNT(date_retour) AS emprunts_retournes
FROM EMPRUNT;
SELECT COUNT(*) AS emprunts_en_cours
FROM EMPRUNT
WHERE date_retour IS NULL;
SELECT SUM(annee_publication) AS somme_annees
FROM OUVRAGE;
SELECT AVG(annee_publication) AS annee_moyenne
FROM OUVRAGE;
SELECT MIN(annee_publication) AS annee_min, MAX(annee_publication) AS annee_max
FROM OUVRAGE;
SELECT a.nom AS auteur, COUNT(o.id) AS nombre_ouvrages
FROM AUTEUR a
JOIN AUTEUR_OUVRAGE ao ON a.id = ao.id_auteur
JOIN OUVRAGE o ON ao.id_ouvrage = o.id
GROUP BY a.nom
ORDER BY nombre_ouvrages DESC;

SELECT a.nom AS auteur, COUNT(o.id) AS nombre_ouvrages
FROM AUTEUR a
JOIN AUTEUR_OUVRAGE ao ON a.id = ao.id_auteur
JOIN OUVRAGE o ON ao.id_ouvrage = o.id
GROUP BY a.nom
HAVING COUNT(o.id) > 2
ORDER BY nombre_ouvrages DESC;
-- Membres ayant emprunté plus de 3 ouvrages disponibles actuellement
SELECT m.nom AS membre, COUNT(e.id) AS nb_emprunts
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
JOIN OUVRAGE o ON e.id_ouvrage = o.id
WHERE o.disponible = TRUE
GROUP BY m.nom
HAVING COUNT(e.id) > 3;

SELECT 
  EXTRACT(YEAR FROM e.date_emprunt) AS annee,
  EXTRACT(MONTH FROM e.date_emprunt) AS mois,
  COUNT(*) AS nb_emprunts
FROM EMPRUNT e
GROUP BY 
  EXTRACT(YEAR FROM e.date_emprunt),
  EXTRACT(MONTH FROM e.date_emprunt)
ORDER BY annee, mois;

SELECT 
  m.nom AS membre,
  SUM(CASE WHEN e.date_retour IS NULL THEN 1 ELSE 0 END) AS emprunts_en_cours,
  SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) AS emprunts_retournes
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
GROUP BY m.nom;
-- exercices d'application:
WITH disponibilite AS (
  SELECT 
    COUNT(*) AS total_ouvrages,
    SUM(CASE WHEN disponible THEN 1 ELSE 0 END) AS nb_disponibles
  FROM OUVRAGE
)
SELECT 
  EXTRACT(YEAR FROM e.date_emprunt) AS annee,
  EXTRACT(MONTH FROM e.date_emprunt) AS mois,
  COUNT(*) AS nb_emprunts,
  COUNT(e.date_retour) AS nb_retours,
  d.total_ouvrages,
  d.nb_disponibles,
  ROUND(d.nb_disponibles * 100.0 / d.total_ouvrages, 2) AS taux_disponibilite
FROM EMPRUNT e
CROSS JOIN disponibilite d
WHERE EXTRACT(YEAR FROM e.date_emprunt) = 2023
GROUP BY 
  EXTRACT(YEAR FROM e.date_emprunt),
  EXTRACT(MONTH FROM e.date_emprunt),
  d.total_ouvrages,
  d.nb_disponibles
ORDER BY annee, mois;
SELECT 
  m.nom AS membre,
  COUNT(e.id) AS nb_emprunts,
  SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) AS nb_retours,
  ROUND(
    SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(e.id),
    2
  ) AS taux_retour
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
WHERE e.date_emprunt >= DATE_SUB('2023-03-01', INTERVAL 12 MONTH)
GROUP BY m.nom
HAVING COUNT(e.id) > 0
ORDER BY nb_emprunts DESC
LIMIT 10;
