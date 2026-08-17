-- Jacob Pruett
-- MySQL Workbench Forward Engineering

CREATE DATABASE IF NOT EXISTS libraryDB;
USE libraryDB;

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';
SET AUTOCOMMIT = 0;

-- -----------------------------------------------------
-- Table `Patrons`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Patrons` ;

CREATE TABLE IF NOT EXISTS `Patrons` (
  `id_patron` INT NOT NULL AUTO_INCREMENT,
  `fname` VARCHAR(45) NOT NULL,
  `lname` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_patron`),
  UNIQUE INDEX `id_patron_UNIQUE` (`id_patron` ASC) VISIBLE)
ENGINE = InnoDB;

INSERT INTO `Patrons` (`fname`, `lname`) VALUES
  ('Ethan', 'Chao'),
  ('Catherine',	'Brown'),
  ('Wade',	'Taylor'),
  ('Tanner',	'Moore'),
  ('Rachel', 'Horton');

-- -----------------------------------------------------
-- Table `Books`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Books` ;

CREATE TABLE IF NOT EXISTS `Books` (
  `id_book` INT NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(100) NOT NULL,
  `isbn` VARCHAR(45) NOT NULL,
  `is_checked_out` TINYINT NULL DEFAULT 0,
  PRIMARY KEY (`id_book`),
  UNIQUE INDEX `id_book_UNIQUE` (`id_book` ASC) VISIBLE,
  UNIQUE INDEX `isbn_UNIQUE` (`isbn` ASC) VISIBLE)
ENGINE = InnoDB;

INSERT INTO `Books` (`title`, `isbn`, `is_checked_out`) VALUES
  ('Writing and Difference', '978-0226143293', 0),
  ('Discourse on Method and Meditations on First Philosophy', '978-0872204201', 1),
  ('Discipline and Punish', '978-0679752554', 0),
  ('Truth and Method', '978-0826476975', 1),
  ('Being and Time', '978-0061575594', 1),
  ('Critique of Pure Reason', '978-0872202573', 0),
  ('Phenomenology of Perception', '978-0415558693', 0),
  ('Philosophical Investigations', '978-1405159289', 1),
  ('Introduction to Phenomenology', '978-0415183734', 1);

-- -----------------------------------------------------
-- Table `Loans`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Loans` ;

CREATE TABLE IF NOT EXISTS `Loans` (
  `id_loan` INT NOT NULL AUTO_INCREMENT,
  `id_patron` INT NOT NULL,
  `checkout_date` DATE NOT NULL,
  PRIMARY KEY (`id_loan`),
  UNIQUE INDEX `id_loan_UNIQUE` (`id_loan` ASC) VISIBLE,
  INDEX `fk_id_patron_idx` (`id_patron` ASC) VISIBLE,
  CONSTRAINT `fk_id_patron`
    FOREIGN KEY (`id_patron`)
    REFERENCES `Patrons` (`id_patron`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

INSERT INTO `Loans` (`id_patron`, `checkout_date`) VALUES
  (3, '2026-07-19'),
  (4, '2026-06-28'),
  (2, '2026-07-01'),
  (1, '2026-07-11');

-- -----------------------------------------------------
-- Table `Authors`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Authors` ;

CREATE TABLE IF NOT EXISTS `Authors` (
  `id_author` INT NOT NULL AUTO_INCREMENT,
  `fname` VARCHAR(45) NOT NULL,
  `lname` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_author`),
  UNIQUE INDEX `id_author_UNIQUE` (`id_author` ASC) VISIBLE)
ENGINE = InnoDB;

INSERT INTO `Authors` (`fname`, `lname`) VALUES
  ('Jacques', 'Derrida'),
  ('René', 'Descartes'),
  ('Michel', 'Foucault'),
  ('Hans-Georg', 'Gadamer'),
  ('Martin', 'Heidegger'),
  ('Immanuel', 'Kant'),
  ('Maurice', 'Merleau-Ponty'),
  ('Ludwig', 'Wittgenstein'),
  ('Dermot', 'Moran');

-- -----------------------------------------------------
-- Table `Books_has_Authors`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Books_has_Authors` ;

CREATE TABLE IF NOT EXISTS `Books_has_Authors` (
  `id_book_has_author` INT NOT NULL AUTO_INCREMENT,
  `id_book` INT NOT NULL,
  `id_author` INT NOT NULL,
  PRIMARY KEY (`id_book_has_author`),
  INDEX `fk_id_author_idx` (`id_author` ASC) VISIBLE,
  INDEX `fk_id_book_idx` (`id_book` ASC) VISIBLE,
  CONSTRAINT `fk_bha_book`
    FOREIGN KEY (`id_book`)
    REFERENCES `Books` (`id_book`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_bha_author`
    FOREIGN KEY (`id_author`)
    REFERENCES `Authors` (`id_author`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

INSERT INTO `Books_has_Authors` (`id_book`, `id_author`) VALUES
  (1, 1),
  (2, 2),
  (3, 3),
  (4, 4),
  (5, 5),
  (6, 6),
  (7, 7),
  (8, 8),
  (9, 9);

-- -----------------------------------------------------
-- Table `Loan_Details`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Loan_Details` ;

CREATE TABLE IF NOT EXISTS `Loan_Details` (
  `id_loan_details` INT NOT NULL AUTO_INCREMENT,
  `id_loan` INT NOT NULL,
  `id_book` INT NOT NULL,
  `due_date` DATE NOT NULL,
  `date_returned` DATE NULL DEFAULT NULL,
  PRIMARY KEY (`id_loan_details`),
  UNIQUE INDEX `id_loan_details_UNIQUE` (`id_loan_details` ASC) VISIBLE,
  INDEX `fk_id_loan_idx` (`id_loan` ASC) VISIBLE,
  INDEX `fk_id_book_idx` (`id_book` ASC) VISIBLE,
  CONSTRAINT `fk_id_book`
    FOREIGN KEY (`id_book`)
    REFERENCES `Books` (`id_book`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_id_loan`
    FOREIGN KEY (`id_loan`)
    REFERENCES `Loans` (`id_loan`)
    ON DELETE CASCADE
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

INSERT INTO `Loan_Details` (`id_loan`, `id_book`, `due_date`, `date_returned`) VALUES
  (1, 2, '2026-08-02', NULL),
  (2, 4, '2026-07-26', NULL),
  (2, 5, '2026-07-12', NULL),
  (3, 8, '2026-07-22', NULL),
  (4, 9, '2026-08-08', NULL);



SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
COMMIT;
