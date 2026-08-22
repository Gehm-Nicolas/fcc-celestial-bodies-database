--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: water_status; Type: TYPE; Schema: public; Owner: freecodecamp
--

CREATE TYPE public.water_status AS ENUM (
    'YES',
    'NO',
    'POSSIBLE'
);


ALTER TYPE public.water_status OWNER TO freecodecamp;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: celestial_object; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.celestial_object (
    celestial_object_id integer NOT NULL,
    name character varying(255) NOT NULL,
    description text NOT NULL,
    diameter_in_light_years double precision,
    weight_in_solar_mass bigint,
    galaxy_id integer
);


ALTER TABLE public.celestial_object OWNER TO freecodecamp;

--
-- Name: celestial_object_celestial_object_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.celestial_object_celestial_object_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.celestial_object_celestial_object_id_seq OWNER TO freecodecamp;

--
-- Name: celestial_object_celestial_object_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.celestial_object_celestial_object_id_seq OWNED BY public.celestial_object.celestial_object_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(255) NOT NULL,
    shape character varying(50) NOT NULL,
    age_in_years bigint,
    num_of_stars bigint,
    size_in_light_years bigint,
    distance_in_light_years_from_earth bigint
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(255) NOT NULL,
    age_in_years bigint,
    diameter_in_km bigint NOT NULL,
    weight_in_ton double precision,
    gravity numeric(5,2) NOT NULL,
    temp_average_in_celsius numeric(6,2),
    has_life boolean DEFAULT false,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(255) NOT NULL,
    description text NOT NULL,
    age_in_million_years integer NOT NULL,
    diameter_in_km integer,
    mass_in_kg double precision,
    surface_gravity double precision,
    has_life boolean,
    has_water public.water_status,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(255) NOT NULL,
    diameter_in_km bigint NOT NULL,
    age_in_years bigint,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: celestial_object celestial_object_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.celestial_object ALTER COLUMN celestial_object_id SET DEFAULT nextval('public.celestial_object_celestial_object_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: celestial_object; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.celestial_object VALUES (1, 'Sagittarius A*', 'A supermassive black hole located at the center of the Milky Way. It governs the orbital motion of stars in the galactic core and is one of the strongest pieces of evidence for black holes in the universe.', 4.65080367e-06, 4300000, 1);
INSERT INTO public.celestial_object VALUES (2, 'Tarantula Nebula', 'The largest and most active star-forming nebula in the Local Group. It contains extremely massive stars and intense radiation fields.', 1000, 800000, 4);
INSERT INTO public.celestial_object VALUES (3, 'Omega Centauri', 'The largest known globular cluster in the Milky Way. It may be the remnant core of a dwarf galaxy that was absorbed by the Milky Way.', 150, 4000000, 1);
INSERT INTO public.celestial_object VALUES (4, 'Draco Dwarf Dark Matter Halo', 'A massive dark matter structure surrounding the Draco Dwarf Galaxy. Draco is one of the most dark-matter-dominated galaxies known, making it a key object for cosmological studies.', 10000, 100000000, 6);
INSERT INTO public.celestial_object VALUES (5, 'Sagittarius Stellar Stream', 'A vast tidal stream of stars and gas created as the Sagittarius Dwarf Spheroidal Galaxy is torn apart by the Milky Way’s gravity. It wraps around the Milky Way.', 300000, 100000000, 3);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'spiral', 13600000000, 400000000000, 120000, 0);
INSERT INTO public.galaxy VALUES (2, 'Canis Major Dwarf', 'irregular', 12000000000, 1000000000, 5000, 25000);
INSERT INTO public.galaxy VALUES (3, 'Sagittarius Dwarf Spheroidal', 'spheroidal', 13000000000, 100000000, 10000, 70000);
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', 'irregular', 13000000000, 30000000000, 14000, 163000);
INSERT INTO public.galaxy VALUES (5, 'Small Magellanic Cloud', 'irregular', 13000000000, 3000000000, 7000, 200000);
INSERT INTO public.galaxy VALUES (6, 'Draco Dwarf', 'spheroidal', 13000000000, 30000000, 2000, 260000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 4500000000, 3475, 7.342e+19, 1.62, -20.00, false, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 4500000000, 22, 10650000000000, 0.01, -40.00, false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 4500000000, 12, 1476000000000, 0.00, -40.00, false, 4);
INSERT INTO public.moon VALUES (4, 'Io', 4500000000, 3643, 8.93e+19, 1.80, -130.00, false, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 4500000000, 3122, 4.8e+19, 1.31, -160.00, false, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 4500000000, 5268, 1.48e+20, 1.43, -163.00, false, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 4500000000, 4821, 1.08e+20, 1.24, -139.00, false, 5);
INSERT INTO public.moon VALUES (8, 'Amalthea', 4500000000, 167, 2.08e+15, 0.02, -160.00, false, 5);
INSERT INTO public.moon VALUES (9, 'Himalia', 4500000000, 170, 4.19e+15, 0.06, -150.00, false, 5);
INSERT INTO public.moon VALUES (10, 'Titan', 4500000000, 5150, 1.35e+20, 1.35, -179.00, false, 6);
INSERT INTO public.moon VALUES (11, 'Enceladus', 4500000000, 504, 1.08e+17, 0.11, -198.00, false, 6);
INSERT INTO public.moon VALUES (12, 'Rhea', 4500000000, 1528, 2.31e+18, 0.26, -174.00, false, 6);
INSERT INTO public.moon VALUES (13, 'Iapetus', 4500000000, 1470, 1.81e+18, 0.22, -143.00, false, 6);
INSERT INTO public.moon VALUES (14, 'Dione', 4500000000, 1123, 1.1e+18, 0.23, -186.00, false, 6);
INSERT INTO public.moon VALUES (15, 'Titania', 4500000000, 1578, 3.42e+18, 0.38, -203.00, false, 7);
INSERT INTO public.moon VALUES (16, 'Oberon', 4500000000, 1523, 3.01e+18, 0.35, -203.00, false, 7);
INSERT INTO public.moon VALUES (17, 'Umbriel', 4500000000, 1169, 1.27e+18, 0.23, -203.00, false, 7);
INSERT INTO public.moon VALUES (18, 'Ariel', 4500000000, 1158, 1.35e+18, 0.27, -213.00, false, 7);
INSERT INTO public.moon VALUES (19, 'Triton', 4500000000, 2707, 2.14e+19, 0.78, -235.00, false, 8);
INSERT INTO public.moon VALUES (20, 'Nereid', 4500000000, 340, 3.1e+16, 0.07, -220.00, false, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Smallest planet and closest to the Sun, with extreme temperature variations.', 4540, 4879, 3.3011e+23, 3.7, false, 'NO', 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Earth-sized planet with a dense CO2 atmosphere and runaway greenhouse effect.', 4540, 12104, 4.8675e+24, 8.87, false, 'NO', 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Only known planet with life, abundant liquid water and breathable atmosphere.', 4540, 12742, 5.97237e+24, 9.81, true, 'YES', 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Rocky planet known as the Red Planet with evidence of ancient water.', 4540, 6779, 6.4171e+23, 3.71, false, 'YES', 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Largest planet in the Solar System, a gas giant with a strong magnetic field.', 4540, 139820, 1.8982e+27, 24.79, false, 'NO', 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas giant famous for its extensive ring system.', 4540, 116460, 5.6834e+26, 10.44, false, 'NO', 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant that rotates on its side with a cold methane atmosphere.', 4540, 50724, 8.681e+25, 8.69, false, 'NO', 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Farthest known planet in the Solar System, with extremely strong winds.', 4540, 49244, 1.02413e+26, 11.15, false, 'YES', 1);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 'Earth-sized exoplanet orbiting within the habitable zone of Proxima Centauri.', 4800, 11400, 1.27e+25, 11, false, 'POSSIBLE', 1);
INSERT INTO public.planet VALUES (10, 'Kepler-186f', 'First Earth-sized exoplanet discovered in a habitable zone.', 4000, 14000, 2.9e+25, 11.2, false, 'POSSIBLE', 1);
INSERT INTO public.planet VALUES (11, 'Kepler-452b', 'Super-Earth located in the habitable zone of a Sun-like star.', 6000, 18000, 5e+25, 19.6, false, 'POSSIBLE', 1);
INSERT INTO public.planet VALUES (12, 'HD 209458 b', 'Hot Jupiter exoplanet with an evaporating atmosphere.', 5000, 143000, 1.31e+27, 9.4, false, 'NO', 1);
INSERT INTO public.planet VALUES (13, 'WASP-12b', 'Extremely hot gas giant being tidally stretched by its star.', 2000, 190000, 2.66e+27, 10.2, false, 'NO', 1);
INSERT INTO public.planet VALUES (14, 'TRAPPIST-1e', 'Rocky exoplanet in the habitable zone of a red dwarf star.', 7600, 11500, 4.8e+24, 9.12, false, 'POSSIBLE', 1);
INSERT INTO public.planet VALUES (15, 'GJ 1214 b', 'Water-rich super-Earth with a thick atmosphere.', 3000, 27000, 3.9e+25, 8.93, false, 'YES', 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 1390000, 4600000000, 1);
INSERT INTO public.star VALUES (2, 'Betelgeuse', 1230000000, 10000000, 1);
INSERT INTO public.star VALUES (3, 'Sirius A', 2380000, 242000000, 1);
INSERT INTO public.star VALUES (4, 'Canis Major Giant Star', 100000000, 10000000000, 2);
INSERT INTO public.star VALUES (5, 'Sagittarius Red Giant', 120000000, 10000000000, 3);
INSERT INTO public.star VALUES (6, 'R136a1', 35000000, 2000000, 4);
INSERT INTO public.star VALUES (7, 'SN 1987A Progenitor (Sanduleak -69 202)', 40000000, 20000000, 4);
INSERT INTO public.star VALUES (8, 'SMC AB 8', 20000000, 5000000, 5);
INSERT INTO public.star VALUES (9, 'NGC 346 Massive Star', 25000000, 3000000, 5);
INSERT INTO public.star VALUES (10, 'Draco Red Giant Star', 90000000, 13000000000, 6);


--
-- Name: celestial_object_celestial_object_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.celestial_object_celestial_object_id_seq', 5, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 15, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 10, true);


--
-- Name: celestial_object celestial_object_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.celestial_object
    ADD CONSTRAINT celestial_object_name_key UNIQUE (name);


--
-- Name: celestial_object celestial_object_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.celestial_object
    ADD CONSTRAINT celestial_object_pkey PRIMARY KEY (celestial_object_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star fk_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: celestial_object fk_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.celestial_object
    ADD CONSTRAINT fk_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon fk_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

