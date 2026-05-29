DROP DATABASE IF EXISTS universe;
CREATE DATABASE universe;
\connect universe

CREATE TABLE galaxy (
  galaxy_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  galaxy_type VARCHAR(100) NOT NULL,
  description TEXT,
  distance_from_earth NUMERIC,
  has_black_hole BOOLEAN NOT NULL,
  discovered_by VARCHAR(100) NOT NULL,
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

CREATE TABLE star (
  star_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,  cd /tmp/universe-sql-solution
  git remote add origin https://github.com/abhisheksharma67185-pixel/freecodecamp-universe-sql.git
  git branch -M main
  galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
  star_type VARCHAR(100) NOT NULL,
  temperature INT NOT NULL,
  magnitude NUMERIC,
  is_visible BOOLEAN NOT NULL,
  discovery TEXT
);

CREATE TABLE planet (
  planet_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  star_id INT NOT NULL REFERENCES star(star_id),
  mass NUMERIC NOT NULL,
  has_life BOOLEAN NOT NULL,
  number_of_moons INT NOT NULL,
  planet_type VARCHAR(100) NOT NULL,
  notes TEXT,
  discovered_by VARCHAR(100)
);

CREATE TABLE moon (
  moon_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  planet_id INT NOT NULL REFERENCES planet(planet_id),
  diameter INT NOT NULL,
  is_habitable BOOLEAN NOT NULL,
  orbit_period NUMERIC,
  details TEXT,
  discovered_by VARCHAR(100)
);

CREATE TABLE asteroid (
  asteroid_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  diameter INT NOT NULL,
  composition TEXT,
  is_dwarf BOOLEAN NOT NULL,
  orbit_years NUMERIC,
  discovered_by VARCHAR(100)
);

INSERT INTO galaxy (name, galaxy_type, description, distance_from_earth, has_black_hole, discovered_by)
VALUES
  ('Milky Way', 'Spiral', 'Our home galaxy containing the Solar System.', 0.0, true, 'Unknown'),
  ('Andromeda', 'Spiral', 'A neighboring galaxy on a collision course with the Milky Way.', 2537000, true, 'Ancient Astronomers'),
  ('Triangulum', 'Spiral', 'A smaller member of the Local Group.', 2720000, false, 'Ancient Astronomers'),
  ('Whirlpool', 'Spiral', 'A grand-design spiral galaxy with prominent arms.', 23700000, true, 'Charles Messier'),
  ('Sombrero', 'Spiral', 'A bright galaxy with a bulging central region.', 29700000, true, 'Pierre Méchain'),
  ('Black Eye', 'Spiral', 'A galaxy with an unusually dark dust lane.', 17000000, false, 'Edward Pigott');

INSERT INTO star (name, galaxy_id, star_type, temperature, magnitude, is_visible, discovery)
VALUES
  ('Sun', 1, 'G-type main-sequence', 5778, -26.74, true, 'Ancient People'),
  ('Rigel', 1, 'Blue supergiant', 11000, 0.12, true, 'Ancient People'),
  ('Proxima Centauri', 1, 'Red dwarf', 3042, 11.13, true, 'Robert Innes'),
  ('Sirius', 1, 'Main-sequence', 9940, -1.46, true, 'Ancient People'),
  ('Vega', 2, 'Main-sequence', 9602, 0.03, true, 'Ancient People'),
  ('Deneb', 2, 'Blue-white supergiant', 8525, 1.25, true, 'Ancient People');

INSERT INTO planet (name, star_id, mass, has_life, number_of_moons, planet_type, notes, discovered_by)
VALUES
  ('Mercury', 1, 0.33, false, 0, 'Terrestrial', 'Small rocky planet closest to the Sun.', 'Ancient People'),
  ('Venus', 1, 4.87, false, 0, 'Terrestrial', 'A hot planet with thick clouds.', 'Ancient People'),
  ('Earth', 1, 5.97, true, 1, 'Terrestrial', 'Our home planet.', 'Ancient People'),
  ('Mars', 1, 0.64, false, 2, 'Terrestrial', 'Known as the Red Planet.', 'Ancient People'),
  ('Jupiter', 1, 1898.0, false, 79, 'Gas giant', 'Largest planet in the Solar System.', 'Ancient People'),
  ('Saturn', 1, 568.0, false, 82, 'Gas giant', 'Ringed gas giant.', 'Ancient People'),
  ('Uranus', 1, 86.8, false, 27, 'Ice giant', 'Tilted planet with rings.', 'Ancient People'),
  ('Neptune', 1, 102.0, false, 14, 'Ice giant', 'Farthest known planet in the Solar System.', 'Ancient People'),
  ('Proxima b', 3, 1.27, false, 0, 'Exoplanet', 'A nearby exoplanet around Proxima Centauri.', 'Astronomers'),
  ('Kepler-186f', 5, 4.0, false, 0, 'Exoplanet', 'An Earth-size planet in the habitable zone.', 'NASA'),
  ('TRAPPIST-1e', 5, 0.62, false, 0, 'Exoplanet', 'One of the TRAPPIST-1 system planets.', 'NASA'),
  ('Gliese 581g', 4, 3.1, false, 0, 'Exoplanet', 'A potential habitable planet.', 'Astronomers');

INSERT INTO moon (name, planet_id, diameter, is_habitable, orbit_period, details, discovered_by)
VALUES
  ('Moon', 3, 3474, false, 27.3, 'Earth''s only natural satellite.', 'Ancient People'),
  ('Phobos', 4, 22, false, 0.3, 'Mars'' inner moon.', 'Asaph Hall'),
  ('Deimos', 4, 12, false, 1.3, 'Mars'' outer moon.', 'Asaph Hall'),
  ('Io', 5, 3643, false, 1.8, 'Volcanically active moon of Jupiter.', 'Galileo Galilei'),
  ('Europa', 5, 3122, false, 3.6, 'Icy moon of Jupiter.', 'Galileo Galilei'),
  ('Ganymede', 5, 5268, false, 7.2, 'Largest moon in the Solar System.', 'Galileo Galilei'),
  ('Callisto', 5, 4821, false, 16.7, 'Heavily cratered moon of Jupiter.', 'Galileo Galilei'),
  ('Titan', 6, 5150, false, 15.9, 'Largest moon of Saturn.', 'Christiaan Huygens'),
  ('Enceladus', 6, 504, false, 1.4, 'Icy moon with geysers.', 'William Herschel'),
  ('Mimas', 6, 396, false, 0.9, 'Small moon with a large crater.', 'William Herschel'),
  ('Triton', 8, 2706, false, 5.9, 'Largest moon of Neptune.', 'William Lassell'),
  ('Nereid', 8, 340, false, 360, 'Irregular moon of Neptune.', 'Gerard Kuiper'),
  ('Charon', 10, 1212, false, 6.4, 'Large moon of a distant dwarf planet.', 'James Christy'),
  ('Europa II', 5, 2100, false, 4.0, 'Hypothetical moon orbiting Europa.', 'Science Fiction'),
  ('Planet X Moon 1', 11, 1500, false, 12.0, 'Outer exoplanet moon.', 'Astronomers'),
  ('Planet X Moon 2', 11, 1800, false, 16.0, 'Outer exoplanet moon.', 'Astronomers'),
  ('Planet X Moon 3', 10, 1600, false, 12.5, 'Habitable zone exomoon.', 'Astronomers'),
  ('Planet X Moon 4', 12, 1200, false, 11.3, 'Distant icy exomoon.', 'Astronomers'),
  ('Planet X Moon 5', 2, 900, false, 8.0, 'Fictional moon used for testing.', 'Science Fiction'),
  ('Planet X Moon 6', 7, 1150, false, 14.2, 'Another test moon entry.', 'Science Fiction');

INSERT INTO asteroid (name, diameter, composition, is_dwarf, orbit_years, discovered_by)
VALUES
  ('Ceres', 946, 'Rocky and icy', true, 4.6, 'Giuseppe Piazzi'),
  ('Vesta', 525, 'Rocky', false, 3.6, 'Heinrich Olbers'),
  ('Pallas', 512, 'Rocky', false, 4.6, 'Heinrich Olbers');
