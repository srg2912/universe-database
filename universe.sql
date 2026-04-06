CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    type VARCHAR(50) NOT NULL,
    distance_m NUMERIC(20, 2) NOT NULL,
    is_spiral BOOLEAN NOT NULL,
    description TEXT
);

CREATE TABLE constellation (
    constellation_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    area_sq_deg NUMERIC(10, 4) NOT NULL,
    is_visible_year BOOLEAN NOT NULL,
    description TEXT,
    background_stars INT
);

CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
    luminosity_class INT NOT NULL,
    is_binary BOOLEAN NOT NULL,
    spectral_type VARCHAR(10)
);

CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    star_id INT NOT NULL REFERENCES star(star_id),
    orbital_period_days NUMERIC(10, 2) NOT NULL,
    is_habitable BOOLEAN NOT NULL,
    mass_earth_units INT
);

CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    planet_id INT NOT NULL REFERENCES planet(planet_id),
    orbital_radius_km NUMERIC(10, 2) NOT NULL,
    is_geologically_active BOOLEAN NOT NULL,
    surface_description TEXT
);

ALTER TABLE galaxy ALTER COLUMN distance_m TYPE NUMERIC(10, 2);
ALTER TABLE galaxy RENAME COLUMN distance_m TO distance_kpc;

INSERT INTO galaxy (name, type, distance_kpc, is_spiral, description) VALUES
('Milky Way', 'Barred Spiral', 100.00, TRUE, 'Our home galaxy.'),
('Andromeda', 'Spiral', 800.00, TRUE, 'The nearest major galaxy.'),
('Triangulum', 'Spiral', 1000.00, TRUE, 'A smaller spiral galaxy.'),
('Whirlpool', 'Spiral', 2500.00, TRUE, 'Known for its prominent spiral arms.'),
('Sombrero', 'Spiral', 900.00, FALSE, 'Characterized by its prominent dust lane.'),
('Messier 83', 'Irregular', 300.00, FALSE, 'A pair of interacting galaxies.');

INSERT INTO constellation (name, area_sq_deg, is_visible_year, description, background_stars) VALUES
('Ursa Major', 15.5, TRUE, 'The Great Bear.', 1200),
('Orion', 8.2, TRUE, 'A prominent winter constellation.', 950),
('Cygnus', 11.0, FALSE, 'The Swan constellation.', 700);

INSERT INTO star (name, galaxy_id, luminosity_class, is_binary, spectral_type) VALUES
('Sun', 1, 5, FALSE, 'G2V'),
('Sirius A', 1, 1, TRUE, 'A1V'),
('Vega', 1, 3, FALSE, 'A0V'),
('Betelgeuse', 1, 1, FALSE, 'M1-2Ia-Iab'),
('Antares', 1, 2, TRUE, 'M1.5III-2');
INSERT INTO star (name, galaxy_id, luminosity_class, is_binary, spectral_type) VALUES
('M31 Core Star', 2, 4, FALSE, 'A2V'),
('M82 Star', 4, 3, TRUE, 'B2V');

INSERT INTO planet (name, star_id, orbital_period_days, is_habitable, mass_earth_units) VALUES
('Earth', 1, 365.25, TRUE, 1);
INSERT INTO planet (name, star_id, orbital_period_days, is_habitable, mass_earth_units) VALUES
('Mars', 1, 687.0, FALSE, 0.1);
INSERT INTO planet (name, star_id, orbital_period_days, is_habitable, mass_earth_units) VALUES
('Jupiter', 1, 4333.0, FALSE, 318);
INSERT INTO planet (name, star_id, orbital_period_days, is_habitable, mass_earth_units) VALUES
('Kepler-186f', 2, 130.0, TRUE, 1.0);
INSERT INTO planet (name, star_id, orbital_period_days, is_habitable, mass_earth_units) VALUES
('Proxima b', 5, 11.2, TRUE, 1.1);
INSERT INTO planet (name, star_id, orbital_period_days, is_habitable, mass_earth_units) VALUES
('Hot Jupiter', 3, 2.1, FALSE, 100);
INSERT INTO planet (name, star_id, orbital_period_days, is_habitable, mass_earth_units) VALUES
('Star-X-1', 1, 100.0, TRUE, 0.8);
INSERT INTO planet (name, star_id, orbital_period_days, is_habitable, mass_earth_units) VALUES
('Star-Y-2', 1, 200.0, TRUE, 0.9);
INSERT INTO planet (name, star_id, orbital_period_days, is_habitable, mass_earth_units) VALUES
('Star-Z-3', 1, 50.0, FALSE, 0.5);
INSERT INTO planet (name, star_id, orbital_period_days, is_habitable, mass_earth_units) VALUES
('Star-A-4', 2, 500.0, TRUE, 1.2);
INSERT INTO planet (name, star_id, orbital_period_days, is_habitable, mass_earth_units) VALUES
('Star-B-5', 4, 80.0, TRUE, 0.95);
INSERT INTO planet (name, star_id, orbital_period_days, is_habitable, mass_earth_units) VALUES
('Star-C-6', 1, 1500.0, FALSE, 2.5);

INSERT INTO moon (name, planet_id, orbital_radius_km, is_geologically_active, surface_description) VALUES
('Luna', 1, 384400, FALSE, 'Rocky, heavily cratered surface.'),
('Phobos', 1, 60000, FALSE, 'Small, irregularly shaped asteroid.'),
('Titan', 3, 126000, FALSE, 'Thick nitrogen atmosphere.'),
('Europa', 1, 378000, TRUE, 'Icy crust, suspected subsurface ocean.'),
('Ganymede', 1, 400000, TRUE, 'Largest moon, complex magnetic field.'),
('Triton', 1, 590000, TRUE, 'Geologically active, retrograde orbit.'),
('Moon-A', 4, 100000, FALSE, 'Distant, stable satellite.'),
('Moon-B', 4, 120000, FALSE, 'Similar to Moon-A.'),
('Moon-C', 5, 50000, TRUE, 'Tidally locked, high activity.'),
('Moon-D', 5, 60000, FALSE, 'Small, captured object.'),
('Moon-E', 6, 80000, TRUE, 'Volcanically young surface.'),
('Moon-F', 6, 90000, FALSE, 'Ancient, heavily eroded.'),
('Moon-G', 7, 150000, FALSE, 'Stable orbit, low activity.'),
('Moon-H', 7, 160000, TRUE, 'Evidence of recent resurfacing.'),
('Moon-I', 8, 200000, FALSE, 'Distant, icy body.'),
('Moon-J', 8, 210000, TRUE, 'Tidal flexing visible.'),
('Moon-K', 9, 110000, FALSE, 'Low gravity retention.'),
('Moon-L', 9, 120000, TRUE, 'Potential subsurface liquid.'),
('Moon-M', 10, 300000, FALSE, 'Large, stable companion.'),
('Moon-N', 10, 310000, TRUE, 'Highly elliptical orbit.');
