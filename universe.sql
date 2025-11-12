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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(255) NOT NULL,
    discovered_by character varying(255) NOT NULL,
    orbital_period numeric,
    is_visible boolean,
    description text,
    distance_from_sun numeric
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(255) NOT NULL,
    type character varying(50) NOT NULL,
    distance_from_earth numeric,
    has_life boolean,
    description text,
    is_visible boolean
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
    planet_id integer,
    type character varying(50) NOT NULL,
    mass numeric,
    has_atmosphere boolean,
    description text,
    distance_from_planet numeric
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
    star_id integer,
    type character varying(50) NOT NULL,
    mass numeric,
    has_life boolean,
    description text,
    distance_from_star numeric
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
    galaxy_id integer,
    type character varying(50) NOT NULL,
    mass numeric,
    has_planets boolean,
    description text,
    is_visible boolean,
    number_of_planets integer,
    age_in_millions integer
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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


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
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', 'Edmond Halley', 75.3, true, 'Most famous short-period comet', 0.586);
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 'Alan Hale and Thomas Bopp', 2533, false, 'Bright comet of 1997', 1.315);
INSERT INTO public.comet VALUES (3, 'Encke', 'Pierre Méchain', 3.3, true, 'Short-period comet visible multiple times per decade', 0.336);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 0, true, 'Our home galaxy', true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 2537000, false, 'Nearest large galaxy', true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 3000000, false, 'Small spiral galaxy', true);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Elliptical', 29000000, false, 'Bright central bulge', true);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 23000000, false, 'Famous spiral galaxy', true);
INSERT INTO public.galaxy VALUES (6, 'Messier 81', 'Spiral', 12000000, false, 'Part of the M81 Group', true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 'Natural Satellite', 0.0123, true, 'Earth''s only natural satellite', 0.384);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 'Natural Satellite', 0.00001, false, 'Mars''s larger moon', 0.009);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 'Natural Satellite', 0.000002, false, 'Mars''s smaller moon', 0.023);
INSERT INTO public.moon VALUES (4, 'Io', 5, 'Volcanic', 0.015, false, 'Largest moon of Jupiter', 0.422);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 'Icy', 0.008, false, 'Jupiter moon with subsurface ocean', 0.671);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 'Icy', 0.025, false, 'Largest moon in the Solar System', 1.070);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 'Icy', 0.018, false, 'Jupiter moon with heavily cratered surface', 1.882);
INSERT INTO public.moon VALUES (8, 'Titan', 6, 'Icy', 0.022, true, 'Saturn moon with thick atmosphere', 1.222);
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, 'Icy', 0.001, false, 'Saturn moon with geysers', 0.238);
INSERT INTO public.moon VALUES (10, 'Mimas', 6, 'Icy', 0.0004, false, 'Small Saturn moon', 0.186);
INSERT INTO public.moon VALUES (11, 'Tethys', 6, 'Icy', 0.001, false, 'Another Saturn moon', 0.295);
INSERT INTO public.moon VALUES (12, 'Dione', 6, 'Icy', 0.001, false, 'Saturn moon', 0.377);
INSERT INTO public.moon VALUES (13, 'Rhea', 6, 'Icy', 0.002, false, 'Saturn moon', 0.527);
INSERT INTO public.moon VALUES (14, 'Oberon', 7, 'Icy', 0.003, false, 'Uranus moon', 0.584);
INSERT INTO public.moon VALUES (15, 'Titania', 7, 'Icy', 0.003, false, 'Uranus moon', 0.436);
INSERT INTO public.moon VALUES (16, 'Ariel', 7, 'Icy', 0.001, false, 'Uranus moon', 0.191);
INSERT INTO public.moon VALUES (17, 'Umbriel', 7, 'Icy', 0.001, false, 'Uranus moon', 0.266);
INSERT INTO public.moon VALUES (18, 'Triton', 8, 'Icy', 0.022, false, 'Neptune moon', 0.355);
INSERT INTO public.moon VALUES (19, 'Nereid', 8, 'Icy', 0.0002, false, 'Neptune moon', 5.513);
INSERT INTO public.moon VALUES (20, 'Charon', 3, 'Icy', 0.012, false, 'Largest moon of Pluto (if included)', 0.019);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', 0.055, false, 'Closest planet to the Sun', 0.39);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', 0.815, false, 'Second planet from the Sun', 0.72);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', 1.0, true, 'Our home planet', 1.0);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', 0.107, false, 'The Red Planet', 1.52);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas Giant', 317.8, false, 'Largest planet in the Solar System', 5.2);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas Giant', 95.2, false, 'Famous for its rings', 9.58);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice Giant', 14.5, false, 'Has a tilted axis', 19.2);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice Giant', 17.1, false, 'Furthest planet from the Sun', 30.1);
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, 'Terrestrial', 1.27, false, 'Exoplanet orbiting Proxima Centauri', 0.048);
INSERT INTO public.planet VALUES (10, 'Sirius c', 3, 'Gas Giant', 2.0, false, 'Hypothetical planet around Sirius', 1.5);
INSERT INTO public.planet VALUES (11, 'Vega I', 6, 'Terrestrial', 0.9, false, 'Planet orbiting Vega', 0.7);
INSERT INTO public.planet VALUES (12, 'Vega II', 6, 'Gas Giant', 1.5, false, 'Second planet orbiting Vega', 1.2);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G-type', 1.0, true, 'The star at the center of the Solar System', true, 8, 4600);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'M-type', 0.123, true, 'Closest star to the Sun', true, 1, 4500);
INSERT INTO public.star VALUES (3, 'Sirius', 1, 'A-type', 2.02, false, 'Brightest star in the night sky', true, 0, 2420);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 1, 'Red Supergiant', 11.6, false, 'Famous red supergiant in Orion', true, 0, 10000);
INSERT INTO public.star VALUES (5, 'Rigel', 1, 'Blue Supergiant', 21.0, false, 'Bright blue star in Orion', true, 0, 8700);
INSERT INTO public.star VALUES (6, 'Vega', 1, 'A-type', 2.1, false, 'Bright star in the Lyra constellation', true, 2, 4550);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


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

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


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
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

