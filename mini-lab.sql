--MISSION 1Créer la base videotheque
CREATE DATABASE videotheque;

SHOW DATABASES;
USE videotheque1;

--Créer une table contact

CREATE TABLE contacts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    ville VARCHAR(50),
    age INT,
    date_ajout DATE,
    favori BOOLEAN DEFAULT FALSE
);

--MISSION 2: Créer la table films

CREATE TABLE films (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(150) NOT NULL,
    realisateur VARCHAR(100) NOT NULL,
    annee INT NOT NULL,
    genre VARCHAR(50),
    duree_min INT,
    note DECIMAL(3,1),
    vu BOOLEAN DEFAULT FALSE,
    date_ajout DATE
);

DESCRIBE films;

--MISSION 3 · CREATE
--Ajouter des films

INSERT INTO contacts (nom, ville, age, date_ajout)
VALUES ('Salma', 'Agadir', 24, '2026-12-01');

INSERT INTO contacts (nom, ville, age, date_ajout) VALUES
('Karim', 'Fes', 31, '2026-12-02'),
('Hiba', 'Tanger', NULL, '2026-12-03');

SELECT * FROM contacts;

INSERT INTO films (titre, realisateur, annee, genre, duree_min, note, vu, date_ajout)
VALUES ('Le Dernier Train', 'Nadia El Fani', 2019, 'Drame', 110, 8.5, TRUE, '2026-12-10');

INSERT INTO films (titre, realisateur, annee, genre, duree_min, note, vu, date_ajout)
VALUES ('Robots en folie', 'Marc Dubois', 2023, 'Comédie', 95, NULL, FALSE, '2026-12-10'),
('Nuit sur Tanger', 'Youssef Amrani', 2012, 'Action', 130, 7.0, TRUE, '2026-12-10'),
('La Maison bleue', 'Sara Benali', 2008, 'Drame', 105, 9.0, TRUE, '2026-12-10'),
('Code Rouge', 'Karim Alaoui', 2021, 'Action', 140, NULL, FALSE, '2026-12-10'),
('L''Aventure secrète', 'Omar Tazi', 2016, 'Aventure', 155, 8.0, TRUE, '2026-12-10'),
('Le Monde sauvage', 'Salma Idrissi', 2010, 'Documentaire', 100, 7.5, TRUE, '2026-12-10'),
('Les Secrets du désert', 'Mehdi Fassi', 2024, 'Documentaire', 160, NULL, FALSE, '2026-12-10');

SELECT COUNT(*) FROM films;

--MISSION 4 · READ Lire et filtrer

SELECT * FROM films WHERE genre = 'Drame';

SELECT * FROM films;
SELECT titre, annee FROM films;
SELECT * FROM films WHERE genre = 'Action';
SELECT * FROM films WHERE note >= 8 AND vu IS TRUE;
SELECT * FROM films WHERE vu IS FALSE;
SELECT * FROM films WHERE annee < 2010 OR duree_min > 150;
SELECT * FROM films WHERE titre LIKE "%bleue%";
SELECT * FROM films WHERE note IS NULL;
SELECT * FROM films ORDER BY annee DESC;
SELECT * FROM films ORDER BY note DESC LIMIT 3;
SELECT COUNT(*) FROM films WHERE vu is FALSE;

--MISSIONS 5 & 6 · UPDATE · DELETE Modifier et supprimer

SELECT * FROM films WHERE id = 2;
--passez vu à TRUE et donnez une note, en UNE requête.
UPDATE films
SET vu = TRUE, note = 8.3
WHERE id = 2;

--Corrigez le titre d’un film (une faute, une majuscule).
UPDATE films
set titre = UPPER(titre)
WHERE id = 2;

--Ajoutez 10 minutes à un film sans retaper la durée : SET duree_min = duree_min + 10
UPDATE films
SET duree_min = duree_min + 10
WHERE id = 2;

--Supprimez un film par son id, après l’avoir affiché avec SELECT.
SELECT * FROM films WHERE id = 3;
DELETE FROM films
WHERE id = 3;

--Supprimez tous les films d’un genre, après avoir affiché ceux qui vont partir.

SELECT * FROM films
WHERE genre = "Drame"

DELETE FROM films
WHERE genre = "Drame"

SELECT COUNT(*) FROM films;

--MISSIONS 7 & 8 : Le piège, puis les règles

CREATE Table films_copie as SELECT * FROM films;
SELECT * FROM films_copie;

UPDATE films_copie
SET note = 0;

SELECT titre, note FROM films_copie;
--le column note dans tout les film modifier

DROP Table films_copie;



INSERT INTO films (titre, realisateur, annee, genre, duree_min, note, vu, date_ajout)
VALUES ('ahmad', 2012, 'action', 120, 2.1, TRUE, 2012-12-02);



--BONUS : 


CREATE Table avis (
    id INT AUTO_INCREMENT PRIMARY KEY,
    film_id INT NOT NULL,
    auteur VARCHAR(100) NOT NULL,
    commentaire TEXT NOT NULL,
    date_avis DATE NOT NULL ,
    Foreign Key (film_id) REFERENCES films(id)
);

DESCRIBE avis;

INSERT INTO avis (film_id, auteur, commentaire, date_avis)
VALUES (2, 'Karim', "Très bon film", '2026-12-12');

SELECT * FROM films;

SELECT * FROM avis;

INSERT INTO avis (film_id, auteur, commentaire, date_avis)
VALUES (6, 'Karim', 'Très bon film, histoire incroyable !', '2026-12-01'),
(8, 'Sara', "Un chef-d’œuvre, je recommande.", '2026-12-02'),
(2, 'Ahmed', 'Excellent film avec beaucoup d’action.', '2026-12-03'),
(2, 'Salma', 'Les personnages sont très intéressants.', '2026-12-04'),
(6, 'Youssef', 'Un film drôle et touchant.', '2026-12-05'),
(7, 'Nadia', 'Une histoire magnifique et émouvante.', '2026-12-06'),
(7, 'Hamza', 'Les effets visuels sont impressionnants.', '2026-12-07'),
(6, 'Mehdi', 'Une comédie agréable à regarder.', '2026-12-09'),
(7, 'Khadija', 'Un univers incroyable et une belle réalisation.', '2026-12-10');


SELECT f.titre, a.auteur, a.commentaire 
FROM avis AS a 
INNER JOIN films AS f 
ON f.id = a.film_id;

SELECT f.titre, a.auteur, a.commentaire
FROM avis AS a
INNER JOIN films as f
ON f.id = a.film_id
WHERE a.commentaire LIKE '%excellent%'

SELECT f.titre,COUNT(a.id) as NUMBER_avis 
FROM avis as a 
LEFT JOIN films as f 
ON f.id = a.film_id 
GROUP BY f.titre;

INSERT INTO films (titre, annee, genre, note, vu, realisateur, duree_min, data_ajout)
VALUES ('oscar', 2023, 'semohamde', 9.4, TRUE, 'somo hamd', 123, '2012-11-12');

INSERT INTO avis (film_id, auteur, commentaire , date_avis)
VALUES (999, 'ahmad','so nice','2012-12-12') ;

--message d'error: [2026-12-13 13:05:25:763] [23000][1452] 
--Cannot add or update a child row: a foreign key constraint fails 
--(`videotheque1`.`avis`, CONSTRAINT `avis_ibfk_1` FOREIGN KEY (`film_id`) 
--REFERENCES `films` (`id`))

SELECT * FROM avis WHERE avis.film_id = 2;
SELECT * FROM films WHERE id = 2;

DELETE FROM films
WHERE id = 2;


SELECT * FROM avis;
SELECT * FROM films