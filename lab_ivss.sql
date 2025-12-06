--
-- PostgreSQL database dump
--

\restrict nSxHH4w7gLr3PM3T3jGNvCMPTafky2pheYzcJN0wl8CSasDhO0G5eu7rh4fdz9E

-- Dumped from database version 15.14
-- Dumped by pg_dump version 15.14

-- Started on 2025-12-06 20:58:47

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
-- TOC entry 215 (class 1259 OID 26180)
-- Name: admin_lab; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.admin_lab (
    id integer NOT NULL,
    username character varying(50) NOT NULL,
    password character varying(255) NOT NULL,
    nama_lengkap character varying(100) NOT NULL,
    email character varying(100) NOT NULL,
    role character varying(20) DEFAULT 'admin'::character varying NOT NULL,
    foto character varying(255) DEFAULT 'default-avatar.png'::character varying,
    status character varying(20) DEFAULT 'aktif'::character varying NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.admin_lab OWNER TO postgres;

--
-- TOC entry 214 (class 1259 OID 26179)
-- Name: admin_lab_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.admin_lab_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.admin_lab_id_seq OWNER TO postgres;

--
-- TOC entry 3461 (class 0 OID 0)
-- Dependencies: 214
-- Name: admin_lab_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.admin_lab_id_seq OWNED BY public.admin_lab.id;


--
-- TOC entry 225 (class 1259 OID 26285)
-- Name: dosen; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dosen (
    id integer NOT NULL,
    nama character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    dosen_profile character varying(255),
    biografi_dosen text,
    lokasi_dosen character varying(255),
    link_sinta_dosen character varying(255),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    password character varying(255)
);


ALTER TABLE public.dosen OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 26284)
-- Name: dosen_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dosen_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.dosen_id_seq OWNER TO postgres;

--
-- TOC entry 3462 (class 0 OID 0)
-- Dependencies: 224
-- Name: dosen_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dosen_id_seq OWNED BY public.dosen.id;


--
-- TOC entry 217 (class 1259 OID 26201)
-- Name: fasilitas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fasilitas (
    id integer NOT NULL,
    nama character varying(255) NOT NULL,
    deskripsi_fasilitas text NOT NULL,
    gambar_fasilitas character varying(255) DEFAULT 'no-image.png'::character varying,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    logo character varying(255)
);


ALTER TABLE public.fasilitas OWNER TO postgres;

--
-- TOC entry 216 (class 1259 OID 26200)
-- Name: fasilitas_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.fasilitas_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.fasilitas_id_seq OWNER TO postgres;

--
-- TOC entry 3463 (class 0 OID 0)
-- Dependencies: 216
-- Name: fasilitas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.fasilitas_id_seq OWNED BY public.fasilitas.id;


--
-- TOC entry 219 (class 1259 OID 26213)
-- Name: galeri; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.galeri (
    id integer NOT NULL,
    gambar_galeri character varying(255) NOT NULL,
    deskripsi_galeri character varying(255),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.galeri OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 26212)
-- Name: galeri_id_galeri_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.galeri_id_galeri_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galeri_id_galeri_seq OWNER TO postgres;

--
-- TOC entry 3464 (class 0 OID 0)
-- Dependencies: 218
-- Name: galeri_id_galeri_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.galeri_id_galeri_seq OWNED BY public.galeri.id;


--
-- TOC entry 223 (class 1259 OID 26270)
-- Name: logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.logs (
    id integer NOT NULL,
    admin_id integer,
    aksi character varying(255) NOT NULL,
    detail text,
    ip_address character varying(45),
    user_agent text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.logs OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 26269)
-- Name: logs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.logs_id_seq OWNER TO postgres;

--
-- TOC entry 3465 (class 0 OID 0)
-- Dependencies: 222
-- Name: logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.logs_id_seq OWNED BY public.logs.id;


--
-- TOC entry 227 (class 1259 OID 26297)
-- Name: mahasiswa; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mahasiswa (
    id integer NOT NULL,
    nama character varying(255) NOT NULL,
    nim character varying(255) NOT NULL,
    prodi character varying(100) NOT NULL,
    email character varying(150) NOT NULL,
    mahasiswa_profile text,
    tahun_lulus integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    password character varying(255) NOT NULL
);


ALTER TABLE public.mahasiswa OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 26296)
-- Name: mahasiswa_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.mahasiswa_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.mahasiswa_id_seq OWNER TO postgres;

--
-- TOC entry 3466 (class 0 OID 0)
-- Dependencies: 226
-- Name: mahasiswa_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.mahasiswa_id_seq OWNED BY public.mahasiswa.id;


--
-- TOC entry 229 (class 1259 OID 26312)
-- Name: pendidikan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pendidikan (
    id integer NOT NULL,
    dosen_id integer,
    jenjang character varying(255),
    jurusan character varying(255),
    universitas character varying(255),
    tahun_lulus integer
);


ALTER TABLE public.pendidikan OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 26311)
-- Name: pendidikan_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pendidikan_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.pendidikan_id_seq OWNER TO postgres;

--
-- TOC entry 3467 (class 0 OID 0)
-- Dependencies: 228
-- Name: pendidikan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pendidikan_id_seq OWNED BY public.pendidikan.id;


--
-- TOC entry 221 (class 1259 OID 26244)
-- Name: riset; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.riset (
    id integer NOT NULL,
    judul character varying(255) NOT NULL,
    link_riset character varying(255) NOT NULL,
    tahun integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.riset OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 26364)
-- Name: riset_dosen; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.riset_dosen (
    id_riset integer NOT NULL,
    id_dosen integer NOT NULL
);


ALTER TABLE public.riset_dosen OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 26243)
-- Name: riset_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.riset_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.riset_id_seq OWNER TO postgres;

--
-- TOC entry 3468 (class 0 OID 0)
-- Dependencies: 220
-- Name: riset_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.riset_id_seq OWNED BY public.riset.id;


--
-- TOC entry 233 (class 1259 OID 26379)
-- Name: riset_mahasiswa; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.riset_mahasiswa (
    id_riset integer NOT NULL,
    id_mahasiswa integer NOT NULL
);


ALTER TABLE public.riset_mahasiswa OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 26326)
-- Name: sertifikat; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sertifikat (
    id integer NOT NULL,
    dosen_id integer,
    nama_sertifikat character varying(255) NOT NULL,
    penyelenggara character varying(255) NOT NULL,
    tahun integer NOT NULL
);


ALTER TABLE public.sertifikat OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 26325)
-- Name: sertifikat_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.sertifikat_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.sertifikat_id_seq OWNER TO postgres;

--
-- TOC entry 3469 (class 0 OID 0)
-- Dependencies: 230
-- Name: sertifikat_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.sertifikat_id_seq OWNED BY public.sertifikat.id;


--
-- TOC entry 234 (class 1259 OID 26394)
-- Name: v_riset_full; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_riset_full AS
SELECT
    NULL::integer AS id_riset,
    NULL::character varying(255) AS judul,
    NULL::character varying(255) AS link_riset,
    NULL::integer AS tahun,
    NULL::timestamp without time zone AS created_at,
    NULL::timestamp without time zone AS updated_at,
    NULL::text AS dosen_peneliti,
    NULL::text AS mahasiswa_peneliti;


ALTER TABLE public.v_riset_full OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 26399)
-- Name: view_dosen_full; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.view_dosen_full AS
SELECT
    NULL::integer AS id,
    NULL::character varying(255) AS nama,
    NULL::character varying(255) AS email,
    NULL::character varying(255) AS dosen_profile,
    NULL::text AS biografi_dosen,
    NULL::character varying(255) AS lokasi_dosen,
    NULL::character varying(255) AS link_sinta_dosen,
    NULL::timestamp without time zone AS created_at,
    NULL::timestamp without time zone AS updated_at,
    NULL::text AS pendidikan,
    NULL::text AS sertifikat;


ALTER TABLE public.view_dosen_full OWNER TO postgres;

--
-- TOC entry 3229 (class 2604 OID 26183)
-- Name: admin_lab id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin_lab ALTER COLUMN id SET DEFAULT nextval('public.admin_lab_id_seq'::regclass);


--
-- TOC entry 3247 (class 2604 OID 26288)
-- Name: dosen id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dosen ALTER COLUMN id SET DEFAULT nextval('public.dosen_id_seq'::regclass);


--
-- TOC entry 3235 (class 2604 OID 26204)
-- Name: fasilitas id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fasilitas ALTER COLUMN id SET DEFAULT nextval('public.fasilitas_id_seq'::regclass);


--
-- TOC entry 3239 (class 2604 OID 26216)
-- Name: galeri id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galeri ALTER COLUMN id SET DEFAULT nextval('public.galeri_id_galeri_seq'::regclass);


--
-- TOC entry 3245 (class 2604 OID 26273)
-- Name: logs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.logs ALTER COLUMN id SET DEFAULT nextval('public.logs_id_seq'::regclass);


--
-- TOC entry 3250 (class 2604 OID 26300)
-- Name: mahasiswa id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mahasiswa ALTER COLUMN id SET DEFAULT nextval('public.mahasiswa_id_seq'::regclass);


--
-- TOC entry 3253 (class 2604 OID 26315)
-- Name: pendidikan id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pendidikan ALTER COLUMN id SET DEFAULT nextval('public.pendidikan_id_seq'::regclass);


--
-- TOC entry 3242 (class 2604 OID 26247)
-- Name: riset id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.riset ALTER COLUMN id SET DEFAULT nextval('public.riset_id_seq'::regclass);


--
-- TOC entry 3254 (class 2604 OID 26329)
-- Name: sertifikat id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sertifikat ALTER COLUMN id SET DEFAULT nextval('public.sertifikat_id_seq'::regclass);


--
-- TOC entry 3437 (class 0 OID 26180)
-- Dependencies: 215
-- Data for Name: admin_lab; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.admin_lab (id, username, password, nama_lengkap, email, role, foto, status, created_at, updated_at) FROM stdin;
2	superadmin	$2y$10$rMMmdwlCjA.RqQ3fTX5XD.o6lhJuFvzLU6TxK7MrAMD5tS8BQDQpq	Ahmad Maulan	ahmad@example.com	superadmin	no-image	aktif	2025-11-30 20:11:52.614628	2025-11-30 20:11:52.614628
3	admin	$2y$10$T19Vv5HFg3WuNHUdqdusT.X5IweyzU7PRfNkNND7XsZwhmbS5RvLS	Budi Santosa	admin@gmail.com	admin	default-avatar.png	aktif	2025-11-30 20:33:32.113553	2025-12-03 20:34:40.512349
\.


--
-- TOC entry 3447 (class 0 OID 26285)
-- Dependencies: 225
-- Data for Name: dosen; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dosen (id, nama, email, dosen_profile, biografi_dosen, lokasi_dosen, link_sinta_dosen, created_at, updated_at, password) FROM stdin;
5	Dr. Ulla Delfana Rosiani, ST., MT.	rosiani@polinema.ac.id	default-avatar.png		Gedung JTI, Lantai 6	https://sinta.kemdiktisaintek.go.id/authors/profile/5976576	2025-12-05 15:12:18.552993	2025-12-05 15:12:44.658136	$2y$10$OLlZRTRmOl0oC3mVRixJaeaaJLAAWG/hfi4q9A335JzQ/dDKeZ8Si
6	Mamluatul Hani'ah, S.Kom., M.Kom	mamluatulhaniah@polinema.ac.id	default-avatar.png		Gedung JTI, Lantai 6	https://sinta.kemdiktisaintek.go.id/authors/profile/6724366	2025-12-06 12:31:23.925096	2025-12-06 12:31:23.925096	$2y$10$SO/GLN0KwQJjrQ1YtFWR9OMsQ4G7t7t8yABN2Q4Q2IZzDFxmiDp0K
\.


--
-- TOC entry 3439 (class 0 OID 26201)
-- Dependencies: 217
-- Data for Name: fasilitas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fasilitas (id, nama, deskripsi_fasilitas, gambar_fasilitas, created_at, updated_at, logo) FROM stdin;
2	AC	Dilengkapi AC yang terbaru	\N	2025-11-29 14:26:04.803653	2025-12-06 12:07:08.835347	1764997628_logo_6933b9fcb5b51.png
\.


--
-- TOC entry 3441 (class 0 OID 26213)
-- Dependencies: 219
-- Data for Name: galeri; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.galeri (id, gambar_galeri, deskripsi_galeri, created_at, updated_at) FROM stdin;
1	20251105_121404.jpg	Suasana kegiatan lab	2025-11-27 22:31:52.675864	2025-11-27 22:31:52.675864
\.


--
-- TOC entry 3445 (class 0 OID 26270)
-- Dependencies: 223
-- Data for Name: logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.logs (id, admin_id, aksi, detail, ip_address, user_agent, created_at) FROM stdin;
18	2	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-11-30 20:13:11.38796
19	2	Logout	Admin keluar dari sistem	::1	\N	2025-11-30 20:13:57.452035
23	2	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-11-30 20:22:46.325692
24	2	Hapus Admin	Menghapus admin: Budi Santo (admin1)	::1	\N	2025-11-30 20:30:01.438177
25	2	Tambah Admin	Menambahkan admin baru: Budi Santo (admin)	::1	\N	2025-11-30 20:33:32.115479
26	2	Edit Admin	Mengedit data admin: Budi Santosa	::1	\N	2025-11-30 20:33:45.554113
27	2	Logout	Admin keluar dari sistem	::1	\N	2025-11-30 20:48:47.293241
28	3	Login Gagal	Percobaan login dengan password salah	::1	\N	2025-11-30 20:48:53.916333
29	3	Login Gagal	Percobaan login dengan password salah	::1	\N	2025-11-30 20:49:04.862043
30	2	Login Gagal	Percobaan login dengan password salah	::1	\N	2025-11-30 20:49:14.73075
31	3	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-11-30 20:50:00.11442
32	3	Logout	Admin keluar dari sistem	::1	\N	2025-11-30 20:51:05.523328
33	2	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-11-30 20:51:18.04618
34	3	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-12-01 10:34:52.048395
35	3	Logout	Admin keluar dari sistem	::1	\N	2025-12-01 10:42:23.938495
36	3	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-12-01 10:42:29.757198
37	3	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-12-01 20:30:59.782999
38	3	Logout	Admin keluar dari sistem	::1	\N	2025-12-01 22:50:30.510112
39	3	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-12-01 22:53:17.68697
40	3	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-12-02 09:13:38.303457
41	3	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-12-02 17:28:01.049287
42	3	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-12-03 10:28:31.936403
43	2	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-12-03 19:30:31.843838
44	2	Tambah Dosen	Menambahkan dosen baru: Dr. Ulla Delfana Rosiani, ST., MT. (rosiani@polinema.ac.id)	::1	\N	2025-12-03 20:14:33.319611
45	2	Edit Admin	Mengedit data admin: Budi Santosa	::1	\N	2025-12-03 20:34:40.515857
46	3	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-12-04 13:31:02.264489
47	3	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-12-04 21:06:20.497268
48	3	Hapus Dosen	Menghapus dosen: Dr. Ulla Delfana Rosiani, ST., MT.	::1	\N	2025-12-04 21:06:32.577488
49	3	Hapus Dosen	Menghapus dosen: Dr. Ulla Delfana Rosiani, ST., MT.	::1	\N	2025-12-04 21:31:57.817334
50	3	Tambah Dosen	Menambahkan dosen baru: Dr. Ulla Delfana Rosiani, ST., MT.	::1	\N	2025-12-04 21:32:55.250712
51	3	Tambah Dosen	Menambahkan dosen baru: Mamluatul Hani'ah, S.Kom., M.Kom	::1	\N	2025-12-04 21:36:28.209047
52	3	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-12-05 08:00:53.520985
53	3	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-12-05 13:31:25.981693
54	3	Hapus Dosen	Menghapus dosen: Mamluatul Hani'ah, S.Kom., M.Kom	::1	\N	2025-12-05 15:10:18.960212
55	3	Hapus Dosen	Menghapus dosen: Dr. Ulla Delfana Rosiani, ST., MT.	::1	\N	2025-12-05 15:10:22.554532
56	3	Tambah Dosen	Menambahkan dosen baru: Dr. Ulla Delfana Rosiani, ST., MT.	::1	\N	2025-12-05 15:12:18.555896
57	3	Edit Dosen	Mengedit data dosen: Dr. Ulla Delfana Rosiani, ST., MT.	::1	\N	2025-12-05 15:12:44.66285
58	3	Logout	Admin keluar dari sistem	::1	\N	2025-12-05 15:53:51.736506
59	2	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-12-05 15:54:03.816597
60	3	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-12-06 11:07:19.626799
61	3	Edit Mahasiswa	Mengedit data mahasiswa: Budi Sentosa	::1	\N	2025-12-06 11:13:56.918564
62	3	Hapus Mahasiswa	Menghapus mahasiswa: Budi Sentosa	::1	\N	2025-12-06 11:21:43.858909
63	3	Hapus Galeri	Menghapus galeri: 	::1	\N	2025-12-06 12:03:35.952541
64	3	Edit Fasilitas	Mengedit fasilitas: AC	::1	\N	2025-12-06 12:07:08.838933
65	3	Tambah Dosen	Menambahkan dosen baru: Mamluatul Hani'ah, S.Kom., M.Kom	::1	\N	2025-12-06 12:31:23.941379
66	3	Tambah Riset	Menambahkan riset: Deteksi Penyakit Tanaman Menggunakan Kamera	::1	\N	2025-12-06 19:39:05.848881
67	3	Edit Riset	Mengedit riset: Deteksi Penyakit Tanaman Menggunakan Kamera	::1	\N	2025-12-06 19:52:56.720152
68	3	Hapus Riset	Menghapus riset: Deteksi Penyakit Tanaman Menggunakan Kamera	::1	\N	2025-12-06 19:54:06.720959
69	3	Logout	Admin keluar dari sistem	::1	\N	2025-12-06 20:56:09.453425
70	3	Login	Admin berhasil login ke sistem	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36	2025-12-06 20:56:26.924198
\.


--
-- TOC entry 3449 (class 0 OID 26297)
-- Dependencies: 227
-- Data for Name: mahasiswa; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mahasiswa (id, nama, nim, prodi, email, mahasiswa_profile, tahun_lulus, created_at, updated_at, password) FROM stdin;
\.


--
-- TOC entry 3451 (class 0 OID 26312)
-- Dependencies: 229
-- Data for Name: pendidikan; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pendidikan (id, dosen_id, jenjang, jurusan, universitas, tahun_lulus) FROM stdin;
6	5	S1	Teknik	Universitas Brawijaya	2001
7	5	S2	Teknik	Universitas Brawijaya	2010
8	6	S1	Ilmu Komputer	Universitas Brawijaya	2014
9	6	S2	Teknik Komputer	Institut Teknologi Sepuluh November	2016
\.


--
-- TOC entry 3443 (class 0 OID 26244)
-- Dependencies: 221
-- Data for Name: riset; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.riset (id, judul, link_riset, tahun, created_at, updated_at) FROM stdin;
1	Herbascan Aplikasi Berbasis Mobile Untuk Mendeteksi Tanaman Herba	...	2024	2025-11-27 23:25:18.017267	2025-11-27 23:25:18.017267
\.


--
-- TOC entry 3454 (class 0 OID 26364)
-- Dependencies: 232
-- Data for Name: riset_dosen; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.riset_dosen (id_riset, id_dosen) FROM stdin;
\.


--
-- TOC entry 3455 (class 0 OID 26379)
-- Dependencies: 233
-- Data for Name: riset_mahasiswa; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.riset_mahasiswa (id_riset, id_mahasiswa) FROM stdin;
\.


--
-- TOC entry 3453 (class 0 OID 26326)
-- Dependencies: 231
-- Data for Name: sertifikat; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sertifikat (id, dosen_id, nama_sertifikat, penyelenggara, tahun) FROM stdin;
3	6	IT Specialist - Artificial Intelligence	Pearson VUE	2025
\.


--
-- TOC entry 3470 (class 0 OID 0)
-- Dependencies: 214
-- Name: admin_lab_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.admin_lab_id_seq', 3, true);


--
-- TOC entry 3471 (class 0 OID 0)
-- Dependencies: 224
-- Name: dosen_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dosen_id_seq', 6, true);


--
-- TOC entry 3472 (class 0 OID 0)
-- Dependencies: 216
-- Name: fasilitas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fasilitas_id_seq', 2, true);


--
-- TOC entry 3473 (class 0 OID 0)
-- Dependencies: 218
-- Name: galeri_id_galeri_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.galeri_id_galeri_seq', 2, true);


--
-- TOC entry 3474 (class 0 OID 0)
-- Dependencies: 222
-- Name: logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.logs_id_seq', 70, true);


--
-- TOC entry 3475 (class 0 OID 0)
-- Dependencies: 226
-- Name: mahasiswa_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.mahasiswa_id_seq', 1, true);


--
-- TOC entry 3476 (class 0 OID 0)
-- Dependencies: 228
-- Name: pendidikan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pendidikan_id_seq', 9, true);


--
-- TOC entry 3477 (class 0 OID 0)
-- Dependencies: 220
-- Name: riset_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.riset_id_seq', 3, true);


--
-- TOC entry 3478 (class 0 OID 0)
-- Dependencies: 230
-- Name: sertifikat_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sertifikat_id_seq', 3, true);


--
-- TOC entry 3256 (class 2606 OID 26196)
-- Name: admin_lab admin_lab_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin_lab
    ADD CONSTRAINT admin_lab_email_key UNIQUE (email);


--
-- TOC entry 3258 (class 2606 OID 26192)
-- Name: admin_lab admin_lab_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin_lab
    ADD CONSTRAINT admin_lab_pkey PRIMARY KEY (id);


--
-- TOC entry 3260 (class 2606 OID 26194)
-- Name: admin_lab admin_lab_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin_lab
    ADD CONSTRAINT admin_lab_username_key UNIQUE (username);


--
-- TOC entry 3270 (class 2606 OID 26294)
-- Name: dosen dosen_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dosen
    ADD CONSTRAINT dosen_pkey PRIMARY KEY (id);


--
-- TOC entry 3262 (class 2606 OID 26211)
-- Name: fasilitas fasilitas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fasilitas
    ADD CONSTRAINT fasilitas_pkey PRIMARY KEY (id);


--
-- TOC entry 3264 (class 2606 OID 26222)
-- Name: galeri galeri_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galeri
    ADD CONSTRAINT galeri_pkey PRIMARY KEY (id);


--
-- TOC entry 3268 (class 2606 OID 26278)
-- Name: logs logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.logs
    ADD CONSTRAINT logs_pkey PRIMARY KEY (id);


--
-- TOC entry 3272 (class 2606 OID 26310)
-- Name: mahasiswa mahasiswa_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mahasiswa
    ADD CONSTRAINT mahasiswa_email_key UNIQUE (email);


--
-- TOC entry 3274 (class 2606 OID 26308)
-- Name: mahasiswa mahasiswa_nim_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mahasiswa
    ADD CONSTRAINT mahasiswa_nim_key UNIQUE (nim);


--
-- TOC entry 3276 (class 2606 OID 26306)
-- Name: mahasiswa mahasiswa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mahasiswa
    ADD CONSTRAINT mahasiswa_pkey PRIMARY KEY (id);


--
-- TOC entry 3278 (class 2606 OID 26319)
-- Name: pendidikan pendidikan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pendidikan
    ADD CONSTRAINT pendidikan_pkey PRIMARY KEY (id);


--
-- TOC entry 3282 (class 2606 OID 26368)
-- Name: riset_dosen riset_dosen_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.riset_dosen
    ADD CONSTRAINT riset_dosen_pkey PRIMARY KEY (id_riset, id_dosen);


--
-- TOC entry 3284 (class 2606 OID 26383)
-- Name: riset_mahasiswa riset_mahasiswa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.riset_mahasiswa
    ADD CONSTRAINT riset_mahasiswa_pkey PRIMARY KEY (id_riset, id_mahasiswa);


--
-- TOC entry 3266 (class 2606 OID 26253)
-- Name: riset riset_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.riset
    ADD CONSTRAINT riset_pkey PRIMARY KEY (id);


--
-- TOC entry 3280 (class 2606 OID 26333)
-- Name: sertifikat sertifikat_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sertifikat
    ADD CONSTRAINT sertifikat_pkey PRIMARY KEY (id);


--
-- TOC entry 3434 (class 2618 OID 26397)
-- Name: v_riset_full _RETURN; Type: RULE; Schema: public; Owner: postgres
--

CREATE OR REPLACE VIEW public.v_riset_full AS
 SELECT r.id AS id_riset,
    r.judul,
    r.link_riset,
    r.tahun,
    r.created_at,
    r.updated_at,
    string_agg(DISTINCT (d.nama)::text, ', '::text) AS dosen_peneliti,
    string_agg(DISTINCT (m.nama)::text, ', '::text) AS mahasiswa_peneliti
   FROM ((((public.riset r
     LEFT JOIN public.riset_dosen rd ON ((r.id = rd.id_riset)))
     LEFT JOIN public.dosen d ON ((rd.id_dosen = d.id)))
     LEFT JOIN public.riset_mahasiswa rm ON ((r.id = rm.id_riset)))
     LEFT JOIN public.mahasiswa m ON ((rm.id_mahasiswa = m.id)))
  GROUP BY r.id;


--
-- TOC entry 3435 (class 2618 OID 26402)
-- Name: view_dosen_full _RETURN; Type: RULE; Schema: public; Owner: postgres
--

CREATE OR REPLACE VIEW public.view_dosen_full AS
 SELECT d.id,
    d.nama,
    d.email,
    d.dosen_profile,
    d.biografi_dosen,
    d.lokasi_dosen,
    d.link_sinta_dosen,
    d.created_at,
    d.updated_at,
    string_agg(DISTINCT concat(COALESCE(p.jenjang, ''::character varying), ' ', COALESCE(p.jurusan, ''::character varying), ' - ', COALESCE(p.universitas, ''::character varying), ' (', COALESCE((p.tahun_lulus)::text, ''::text), ')'), ', '::text) AS pendidikan,
    string_agg(DISTINCT concat(s.nama_sertifikat, ' - ', s.penyelenggara, ' (', (s.tahun)::text, ')'), ', '::text) AS sertifikat
   FROM ((public.dosen d
     LEFT JOIN public.pendidikan p ON ((p.dosen_id = d.id)))
     LEFT JOIN public.sertifikat s ON ((s.dosen_id = d.id)))
  GROUP BY d.id
  ORDER BY d.created_at DESC;


--
-- TOC entry 3285 (class 2606 OID 26279)
-- Name: logs logs_admin_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.logs
    ADD CONSTRAINT logs_admin_id_fkey FOREIGN KEY (admin_id) REFERENCES public.admin_lab(id) ON DELETE CASCADE;


--
-- TOC entry 3286 (class 2606 OID 26320)
-- Name: pendidikan pendidikan_dosen_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pendidikan
    ADD CONSTRAINT pendidikan_dosen_id_fkey FOREIGN KEY (dosen_id) REFERENCES public.dosen(id);


--
-- TOC entry 3288 (class 2606 OID 26374)
-- Name: riset_dosen riset_dosen_id_dosen_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.riset_dosen
    ADD CONSTRAINT riset_dosen_id_dosen_fkey FOREIGN KEY (id_dosen) REFERENCES public.dosen(id);


--
-- TOC entry 3289 (class 2606 OID 26369)
-- Name: riset_dosen riset_dosen_id_riset_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.riset_dosen
    ADD CONSTRAINT riset_dosen_id_riset_fkey FOREIGN KEY (id_riset) REFERENCES public.riset(id);


--
-- TOC entry 3290 (class 2606 OID 26389)
-- Name: riset_mahasiswa riset_mahasiswa_id_mahasiswa_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.riset_mahasiswa
    ADD CONSTRAINT riset_mahasiswa_id_mahasiswa_fkey FOREIGN KEY (id_mahasiswa) REFERENCES public.mahasiswa(id);


--
-- TOC entry 3291 (class 2606 OID 26384)
-- Name: riset_mahasiswa riset_mahasiswa_id_riset_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.riset_mahasiswa
    ADD CONSTRAINT riset_mahasiswa_id_riset_fkey FOREIGN KEY (id_riset) REFERENCES public.riset(id);


--
-- TOC entry 3287 (class 2606 OID 26334)
-- Name: sertifikat sertifikat_dosen_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sertifikat
    ADD CONSTRAINT sertifikat_dosen_id_fkey FOREIGN KEY (dosen_id) REFERENCES public.dosen(id);


-- Completed on 2025-12-06 20:58:47

--
-- PostgreSQL database dump complete
--

\unrestrict nSxHH4w7gLr3PM3T3jGNvCMPTafky2pheYzcJN0wl8CSasDhO0G5eu7rh4fdz9E

