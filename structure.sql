--
-- PostgreSQL database dump
--

\restrict GclM7KWbF42kl2YpmeM7zeEsen3ihX15c6jyoTtNLbpXcTszFQowrPcnSSKbiPt

-- Dumped from database version 13.23 (Debian 13.23-1.pgdg13+1)
-- Dumped by pg_dump version 13.23 (Debian 13.23-1.pgdg13+1)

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
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA public;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbl_flow_approval; Type: TABLE; Schema: public; Owner: dgx
--

CREATE TABLE public.tbl_flow_approval (
    id_approval uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    id_schedule character varying(50) NOT NULL,
    id_hari character varying(10) NOT NULL,
    username character varying(400) NOT NULL,
    working_dir character varying(300) NOT NULL,
    durasi integer NOT NULL,
    id_mesin character varying(50) NOT NULL,
    docker_file character varying(400) NOT NULL,
    created_at timestamp without time zone NOT NULL,
    deleted_at timestamp without time zone,
    active boolean NOT NULL
);


ALTER TABLE public.tbl_flow_approval OWNER TO dgx;

--
-- Name: tbl_flow_build; Type: TABLE; Schema: public; Owner: dgx
--

CREATE TABLE public.tbl_flow_build (
    tag character varying(100) NOT NULL,
    img_name character varying(500) NOT NULL,
    id_approval uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    id_schedule character varying(50) NOT NULL,
    id_hari character varying(10) NOT NULL,
    username character varying(400) NOT NULL,
    working_dir character varying(300) NOT NULL,
    durasi integer NOT NULL,
    id_mesin character varying(50) NOT NULL,
    docker_file character varying(400) NOT NULL,
    created_at timestamp without time zone NOT NULL,
    deleted_at timestamp without time zone,
    executed_at timestamp without time zone,
    active boolean NOT NULL
);


ALTER TABLE public.tbl_flow_build OWNER TO dgx;

--
-- Name: tbl_flow_run; Type: TABLE; Schema: public; Owner: dgx
--

CREATE TABLE public.tbl_flow_run (
    id_container character varying(200) NOT NULL,
    port character varying(50) NOT NULL,
    jupyter_token character varying(100) NOT NULL,
    tag character varying(100) NOT NULL,
    img_name character varying(500) NOT NULL,
    id_approval uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    id_schedule character varying(50) NOT NULL,
    id_hari character varying(10) NOT NULL,
    username character varying(400) NOT NULL,
    working_dir character varying(300) NOT NULL,
    durasi integer NOT NULL,
    id_mesin character varying(50) NOT NULL,
    docker_file character varying(400) NOT NULL,
    running_at timestamp without time zone,
    stoped_at timestamp without time zone,
    active boolean NOT NULL
);


ALTER TABLE public.tbl_flow_run OWNER TO dgx;

--
-- Name: tbl_gpu_schedule; Type: TABLE; Schema: public; Owner: dgx
--

CREATE TABLE public.tbl_gpu_schedule (
    id_schedule uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    id_hari character varying(30) NOT NULL,
    status boolean NOT NULL,
    mig_device character varying(20) NOT NULL,
    id_mesin character varying(50) NOT NULL,
    keterangan character varying(255)
);


ALTER TABLE public.tbl_gpu_schedule OWNER TO dgx;

--
-- Name: tbl_mesin; Type: TABLE; Schema: public; Owner: dgx
--

CREATE TABLE public.tbl_mesin (
    id_mesin uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    nama_mesin character varying(255) NOT NULL,
    status character varying(20) NOT NULL,
    description character varying(255),
    url character varying(255) NOT NULL,
    gpu integer,
    mig_pergpu integer
);


ALTER TABLE public.tbl_mesin OWNER TO dgx;

--
-- Data for Name: tbl_flow_approval; Type: TABLE DATA; Schema: public; Owner: dgx
--

COPY public.tbl_flow_approval (id_approval, id_schedule, id_hari, username, working_dir, durasi, id_mesin, docker_file, created_at, deleted_at, active) FROM stdin;
\.


--
-- Data for Name: tbl_flow_build; Type: TABLE DATA; Schema: public; Owner: dgx
--

COPY public.tbl_flow_build (tag, img_name, id_approval, id_schedule, id_hari, username, working_dir, durasi, id_mesin, docker_file, created_at, deleted_at, executed_at, active) FROM stdin;
\.


--
-- Data for Name: tbl_flow_run; Type: TABLE DATA; Schema: public; Owner: dgx
--

COPY public.tbl_flow_run (id_container, port, jupyter_token, tag, img_name, id_approval, id_schedule, id_hari, username, working_dir, durasi, id_mesin, docker_file, running_at, stoped_at, active) FROM stdin;
\.


--
-- Data for Name: tbl_gpu_schedule; Type: TABLE DATA; Schema: public; Owner: dgx
--

COPY public.tbl_gpu_schedule (id_schedule, id_hari, status, mig_device, id_mesin, keterangan) FROM stdin;
\.


--
-- Data for Name: tbl_mesin; Type: TABLE DATA; Schema: public; Owner: dgx
--

COPY public.tbl_mesin (id_mesin, nama_mesin, status, description, url, gpu, mig_pergpu) FROM stdin;
\.


--
-- Name: tbl_flow_approval tbl_flow_approval_pk_1; Type: CONSTRAINT; Schema: public; Owner: dgx
--

ALTER TABLE ONLY public.tbl_flow_approval
    ADD CONSTRAINT tbl_flow_approval_pk_1 PRIMARY KEY (id_approval);


--
-- Name: tbl_mesin tbl_mesin_pk; Type: CONSTRAINT; Schema: public; Owner: dgx
--

ALTER TABLE ONLY public.tbl_mesin
    ADD CONSTRAINT tbl_mesin_pk PRIMARY KEY (id_mesin);


--
-- Name: tbl_gpu_schedule tbl_prototype_full_pk_1; Type: CONSTRAINT; Schema: public; Owner: dgx
--

ALTER TABLE ONLY public.tbl_gpu_schedule
    ADD CONSTRAINT tbl_prototype_full_pk_1 PRIMARY KEY (id_schedule);


--
-- PostgreSQL database dump complete
--

\unrestrict GclM7KWbF42kl2YpmeM7zeEsen3ihX15c6jyoTtNLbpXcTszFQowrPcnSSKbiPt

