--
-- PostgreSQL database dump
--

\restrict FuP0uqeWSMugtiJktLm4M44yG4N1d7z4jzIN8HYoUHumauSE5I9jZo7vNnLKcKh

-- Dumped from database version 15.19 (Debian 15.19-1.pgdg13+2)
-- Dumped by pg_dump version 15.19 (Debian 15.19-1.pgdg13+2)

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
-- Name: quarantine; Type: SCHEMA; Schema: -; Owner: superset
--

CREATE SCHEMA quarantine;


ALTER SCHEMA quarantine OWNER TO superset;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: admin_users; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.admin_users (
    id integer NOT NULL,
    email text NOT NULL,
    password_hash text NOT NULL,
    display_name text,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.admin_users OWNER TO superset;

--
-- Name: admin_users_id_seq; Type: SEQUENCE; Schema: public; Owner: superset
--

CREATE SEQUENCE public.admin_users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.admin_users_id_seq OWNER TO superset;

--
-- Name: admin_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: superset
--

ALTER SEQUENCE public.admin_users_id_seq OWNED BY public.admin_users.id;


--
-- Name: alembic_version; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.alembic_version (
    version_num character varying(32) NOT NULL
);


ALTER TABLE public.alembic_version OWNER TO superset;

--
-- Name: historical_backfill_progress; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.historical_backfill_progress (
    id integer NOT NULL,
    source text NOT NULL,
    target_date date NOT NULL,
    articles_found integer DEFAULT 0,
    articles_inserted integer DEFAULT 0,
    completed_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.historical_backfill_progress OWNER TO superset;

--
-- Name: historical_backfill_progress_id_seq; Type: SEQUENCE; Schema: public; Owner: superset
--

CREATE SEQUENCE public.historical_backfill_progress_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.historical_backfill_progress_id_seq OWNER TO superset;

--
-- Name: historical_backfill_progress_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: superset
--

ALTER SEQUENCE public.historical_backfill_progress_id_seq OWNED BY public.historical_backfill_progress.id;


--
-- Name: historical_backfill_urls; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.historical_backfill_urls (
    id integer NOT NULL,
    source text NOT NULL,
    url text NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    published_at timestamp without time zone,
    discovered_at timestamp without time zone DEFAULT now(),
    processed_at timestamp without time zone,
    error_text text,
    attempt_count integer DEFAULT 0 NOT NULL,
    claimed_at timestamp without time zone,
    discovery_rank integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.historical_backfill_urls OWNER TO superset;

--
-- Name: historical_backfill_urls_id_seq; Type: SEQUENCE; Schema: public; Owner: superset
--

CREATE SEQUENCE public.historical_backfill_urls_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.historical_backfill_urls_id_seq OWNER TO superset;

--
-- Name: historical_backfill_urls_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: superset
--

ALTER SEQUENCE public.historical_backfill_urls_id_seq OWNED BY public.historical_backfill_urls.id;


--
-- Name: historical_cursor_state; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.historical_cursor_state (
    source text NOT NULL,
    cursor text,
    exhausted boolean DEFAULT false NOT NULL,
    updated_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.historical_cursor_state OWNER TO superset;

--
-- Name: historical_idwalk_cursor; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.historical_idwalk_cursor (
    source text NOT NULL,
    next_id integer NOT NULL,
    exhausted boolean DEFAULT false NOT NULL,
    updated_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.historical_idwalk_cursor OWNER TO superset;

--
-- Name: nepse_broker; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.nepse_broker (
    member_code integer NOT NULL,
    member_name text NOT NULL,
    active_status text,
    membership_type text,
    is_dealer boolean,
    nepse_member_id integer,
    updated_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.nepse_broker OWNER TO superset;

--
-- Name: nepse_broker_member_code_seq; Type: SEQUENCE; Schema: public; Owner: superset
--

CREATE SEQUENCE public.nepse_broker_member_code_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.nepse_broker_member_code_seq OWNER TO superset;

--
-- Name: nepse_broker_member_code_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: superset
--

ALTER SEQUENCE public.nepse_broker_member_code_seq OWNED BY public.nepse_broker.member_code;


--
-- Name: nepse_floorsheet; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.nepse_floorsheet (
    id integer NOT NULL,
    contract_id bigint NOT NULL,
    symbol text NOT NULL,
    buyer_broker_name text,
    seller_broker_name text,
    contract_quantity bigint,
    contract_rate double precision,
    contract_amount double precision,
    business_date text,
    trade_time text,
    scraped_at timestamp without time zone DEFAULT now(),
    stock_id integer,
    trade_book_id bigint,
    buyer_member_id integer,
    seller_member_id integer
);


ALTER TABLE public.nepse_floorsheet OWNER TO superset;

--
-- Name: nepse_floorsheet_id_seq; Type: SEQUENCE; Schema: public; Owner: superset
--

CREATE SEQUENCE public.nepse_floorsheet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.nepse_floorsheet_id_seq OWNER TO superset;

--
-- Name: nepse_floorsheet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: superset
--

ALTER SEQUENCE public.nepse_floorsheet_id_seq OWNED BY public.nepse_floorsheet.id;


--
-- Name: nepse_index; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.nepse_index (
    id integer NOT NULL,
    index_name text NOT NULL,
    value double precision,
    change double precision,
    percent_change double precision,
    scraped_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.nepse_index OWNER TO superset;

--
-- Name: nepse_index_daily; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.nepse_index_daily (
    index_name text NOT NULL,
    trade_date date NOT NULL,
    open double precision,
    high double precision,
    low double precision,
    close double precision,
    volume double precision,
    turnover double precision,
    total_transactions integer,
    source text NOT NULL,
    updated_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.nepse_index_daily OWNER TO superset;

--
-- Name: nepse_index_id_seq; Type: SEQUENCE; Schema: public; Owner: superset
--

CREATE SEQUENCE public.nepse_index_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.nepse_index_id_seq OWNER TO superset;

--
-- Name: nepse_index_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: superset
--

ALTER SEQUENCE public.nepse_index_id_seq OWNED BY public.nepse_index.id;


--
-- Name: nepse_intraday_tick; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.nepse_intraday_tick (
    symbol text NOT NULL,
    tick_time timestamp without time zone NOT NULL,
    instrument_type text NOT NULL,
    price double precision NOT NULL,
    volume double precision,
    source text NOT NULL
);


ALTER TABLE public.nepse_intraday_tick OWNER TO superset;

--
-- Name: nepse_market_depth; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.nepse_market_depth (
    id integer NOT NULL,
    security_id integer NOT NULL,
    symbol text NOT NULL,
    total_buy_qty integer,
    total_sell_qty integer,
    buy_levels jsonb,
    sell_levels jsonb,
    scraped_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.nepse_market_depth OWNER TO superset;

--
-- Name: nepse_market_depth_id_seq; Type: SEQUENCE; Schema: public; Owner: superset
--

CREATE SEQUENCE public.nepse_market_depth_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.nepse_market_depth_id_seq OWNER TO superset;

--
-- Name: nepse_market_depth_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: superset
--

ALTER SEQUENCE public.nepse_market_depth_id_seq OWNED BY public.nepse_market_depth.id;


--
-- Name: nepse_news; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.nepse_news (
    id integer NOT NULL,
    source text NOT NULL,
    portal_tier text NOT NULL,
    url text NOT NULL,
    title text,
    body text,
    category text,
    published_at timestamp without time zone,
    scraped_at timestamp without time zone DEFAULT now(),
    fields_backfill_attempts integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.nepse_news OWNER TO superset;

--
-- Name: nepse_news_id_seq; Type: SEQUENCE; Schema: public; Owner: superset
--

CREATE SEQUENCE public.nepse_news_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.nepse_news_id_seq OWNER TO superset;

--
-- Name: nepse_news_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: superset
--

ALTER SEQUENCE public.nepse_news_id_seq OWNED BY public.nepse_news.id;


--
-- Name: nepse_sector_summary; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.nepse_sector_summary (
    id integer NOT NULL,
    sector_name text NOT NULL,
    total_turnover double precision,
    total_trade_quantity bigint,
    total_transactions integer,
    total_scrips_traded integer,
    business_date text,
    scraped_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.nepse_sector_summary OWNER TO superset;

--
-- Name: nepse_sector_summary_id_seq; Type: SEQUENCE; Schema: public; Owner: superset
--

CREATE SEQUENCE public.nepse_sector_summary_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.nepse_sector_summary_id_seq OWNER TO superset;

--
-- Name: nepse_sector_summary_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: superset
--

ALTER SEQUENCE public.nepse_sector_summary_id_seq OWNED BY public.nepse_sector_summary.id;


--
-- Name: nepse_security; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.nepse_security (
    security_id integer NOT NULL,
    symbol text NOT NULL,
    security_name text,
    company_name text,
    sector_name text,
    instrument_type text,
    status text,
    updated_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.nepse_security OWNER TO superset;

--
-- Name: nepse_stock_daily; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.nepse_stock_daily (
    symbol text NOT NULL,
    trade_date date NOT NULL,
    security_id integer,
    open double precision,
    high double precision,
    low double precision,
    close double precision,
    volume double precision,
    turnover double precision,
    total_trades integer,
    adj_open double precision,
    adj_high double precision,
    adj_low double precision,
    adj_close double precision,
    source text NOT NULL,
    updated_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.nepse_stock_daily OWNER TO superset;

--
-- Name: nepse_today_price; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.nepse_today_price (
    id integer NOT NULL,
    security_id integer,
    symbol text NOT NULL,
    security_name text,
    open_price double precision,
    high_price double precision,
    low_price double precision,
    close_price double precision,
    previous_close double precision,
    ltp double precision,
    percent_change double precision,
    total_trade_quantity bigint,
    total_trade_value double precision,
    total_trades integer,
    business_date text,
    scraped_at timestamp without time zone DEFAULT now(),
    average_traded_price double precision,
    last_updated_time timestamp without time zone
);


ALTER TABLE public.nepse_today_price OWNER TO superset;

--
-- Name: nepse_today_price_id_seq; Type: SEQUENCE; Schema: public; Owner: superset
--

CREATE SEQUENCE public.nepse_today_price_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.nepse_today_price_id_seq OWNER TO superset;

--
-- Name: nepse_today_price_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: superset
--

ALTER SEQUENCE public.nepse_today_price_id_seq OWNED BY public.nepse_today_price.id;


--
-- Name: pipeline_run_logs; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.pipeline_run_logs (
    id integer NOT NULL,
    status text NOT NULL,
    message text,
    error_text text,
    news_total integer DEFAULT 0,
    news_inserted integer DEFAULT 0,
    nepse_records integer DEFAULT 0,
    nepse_source text,
    started_at timestamp without time zone,
    finished_at timestamp without time zone,
    duration_ms integer,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.pipeline_run_logs OWNER TO superset;

--
-- Name: pipeline_run_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: superset
--

CREATE SEQUENCE public.pipeline_run_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.pipeline_run_logs_id_seq OWNER TO superset;

--
-- Name: pipeline_run_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: superset
--

ALTER SEQUENCE public.pipeline_run_logs_id_seq OWNED BY public.pipeline_run_logs.id;


--
-- Name: research_backfill_state; Type: TABLE; Schema: public; Owner: superset
--

CREATE TABLE public.research_backfill_state (
    dataset text NOT NULL,
    symbol text NOT NULL,
    oldest_covered timestamp without time zone,
    newest_covered timestamp without time zone,
    exhausted boolean DEFAULT false NOT NULL,
    rows_written bigint DEFAULT '0'::bigint NOT NULL,
    last_error text,
    last_run_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.research_backfill_state OWNER TO superset;

--
-- Name: research_index_drawdown; Type: VIEW; Schema: public; Owner: superset
--

CREATE VIEW public.research_index_drawdown AS
 SELECT nepse_index_daily.index_name,
    nepse_index_daily.trade_date,
    nepse_index_daily.close,
    ln((nepse_index_daily.close / lag(nepse_index_daily.close) OVER w)) AS log_return,
    max(nepse_index_daily.close) OVER w AS running_peak,
    ((nepse_index_daily.close / max(nepse_index_daily.close) OVER w) - (1)::double precision) AS drawdown
   FROM public.nepse_index_daily
  WHERE (nepse_index_daily.close > (0)::double precision)
  WINDOW w AS (PARTITION BY nepse_index_daily.index_name ORDER BY nepse_index_daily.trade_date);


ALTER TABLE public.research_index_drawdown OWNER TO superset;

--
-- Name: nepse_index_20261015_152239; Type: TABLE; Schema: quarantine; Owner: superset
--

CREATE TABLE quarantine.nepse_index_20261015_152239 (
    id integer NOT NULL,
    index_name text NOT NULL,
    value double precision,
    change double precision,
    percent_change double precision,
    scraped_at timestamp without time zone
);


ALTER TABLE quarantine.nepse_index_20261015_152239 OWNER TO superset;

--
-- Name: nepse_index_20261105_110059; Type: TABLE; Schema: quarantine; Owner: superset
--

CREATE TABLE quarantine.nepse_index_20261105_110059 (
    id integer NOT NULL,
    index_name text NOT NULL,
    value double precision,
    change double precision,
    percent_change double precision,
    scraped_at timestamp without time zone
);


ALTER TABLE quarantine.nepse_index_20261105_110059 OWNER TO superset;

--
-- Name: nepse_market_depth_20261015_152239; Type: TABLE; Schema: quarantine; Owner: superset
--

CREATE TABLE quarantine.nepse_market_depth_20261015_152239 (
    id integer NOT NULL,
    security_id integer NOT NULL,
    symbol text NOT NULL,
    total_buy_qty integer,
    total_sell_qty integer,
    buy_levels jsonb,
    sell_levels jsonb,
    scraped_at timestamp without time zone
);


ALTER TABLE quarantine.nepse_market_depth_20261015_152239 OWNER TO superset;

--
-- Name: nepse_market_depth_20261105_110059; Type: TABLE; Schema: quarantine; Owner: superset
--

CREATE TABLE quarantine.nepse_market_depth_20261105_110059 (
    id integer NOT NULL,
    security_id integer NOT NULL,
    symbol text NOT NULL,
    total_buy_qty integer,
    total_sell_qty integer,
    buy_levels jsonb,
    sell_levels jsonb,
    scraped_at timestamp without time zone
);


ALTER TABLE quarantine.nepse_market_depth_20261105_110059 OWNER TO superset;

--
-- Name: nepse_today_price_20261015_152239; Type: TABLE; Schema: quarantine; Owner: superset
--

CREATE TABLE quarantine.nepse_today_price_20261015_152239 (
    id integer NOT NULL,
    security_id integer,
    symbol text NOT NULL,
    security_name text,
    open_price double precision,
    high_price double precision,
    low_price double precision,
    close_price double precision,
    previous_close double precision,
    ltp double precision,
    percent_change double precision,
    total_trade_quantity bigint,
    total_trade_value double precision,
    total_trades integer,
    business_date text,
    scraped_at timestamp without time zone,
    average_traded_price double precision,
    last_updated_time timestamp without time zone
);


ALTER TABLE quarantine.nepse_today_price_20261015_152239 OWNER TO superset;

--
-- Name: admin_users id; Type: DEFAULT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.admin_users ALTER COLUMN id SET DEFAULT nextval('public.admin_users_id_seq'::regclass);


--
-- Name: historical_backfill_progress id; Type: DEFAULT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.historical_backfill_progress ALTER COLUMN id SET DEFAULT nextval('public.historical_backfill_progress_id_seq'::regclass);


--
-- Name: historical_backfill_urls id; Type: DEFAULT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.historical_backfill_urls ALTER COLUMN id SET DEFAULT nextval('public.historical_backfill_urls_id_seq'::regclass);


--
-- Name: nepse_broker member_code; Type: DEFAULT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_broker ALTER COLUMN member_code SET DEFAULT nextval('public.nepse_broker_member_code_seq'::regclass);


--
-- Name: nepse_floorsheet id; Type: DEFAULT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_floorsheet ALTER COLUMN id SET DEFAULT nextval('public.nepse_floorsheet_id_seq'::regclass);


--
-- Name: nepse_index id; Type: DEFAULT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_index ALTER COLUMN id SET DEFAULT nextval('public.nepse_index_id_seq'::regclass);


--
-- Name: nepse_market_depth id; Type: DEFAULT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_market_depth ALTER COLUMN id SET DEFAULT nextval('public.nepse_market_depth_id_seq'::regclass);


--
-- Name: nepse_news id; Type: DEFAULT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_news ALTER COLUMN id SET DEFAULT nextval('public.nepse_news_id_seq'::regclass);


--
-- Name: nepse_sector_summary id; Type: DEFAULT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_sector_summary ALTER COLUMN id SET DEFAULT nextval('public.nepse_sector_summary_id_seq'::regclass);


--
-- Name: nepse_today_price id; Type: DEFAULT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_today_price ALTER COLUMN id SET DEFAULT nextval('public.nepse_today_price_id_seq'::regclass);


--
-- Name: pipeline_run_logs id; Type: DEFAULT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.pipeline_run_logs ALTER COLUMN id SET DEFAULT nextval('public.pipeline_run_logs_id_seq'::regclass);


--
-- Name: admin_users admin_users_email_key; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.admin_users
    ADD CONSTRAINT admin_users_email_key UNIQUE (email);


--
-- Name: admin_users admin_users_pkey; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.admin_users
    ADD CONSTRAINT admin_users_pkey PRIMARY KEY (id);


--
-- Name: alembic_version alembic_version_pkc; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.alembic_version
    ADD CONSTRAINT alembic_version_pkc PRIMARY KEY (version_num);


--
-- Name: historical_backfill_progress historical_backfill_progress_pkey; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.historical_backfill_progress
    ADD CONSTRAINT historical_backfill_progress_pkey PRIMARY KEY (id);


--
-- Name: historical_backfill_urls historical_backfill_urls_pkey; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.historical_backfill_urls
    ADD CONSTRAINT historical_backfill_urls_pkey PRIMARY KEY (id);


--
-- Name: historical_cursor_state historical_cursor_state_pkey; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.historical_cursor_state
    ADD CONSTRAINT historical_cursor_state_pkey PRIMARY KEY (source);


--
-- Name: historical_idwalk_cursor historical_idwalk_cursor_pkey; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.historical_idwalk_cursor
    ADD CONSTRAINT historical_idwalk_cursor_pkey PRIMARY KEY (source);


--
-- Name: nepse_broker nepse_broker_pkey; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_broker
    ADD CONSTRAINT nepse_broker_pkey PRIMARY KEY (member_code);


--
-- Name: nepse_floorsheet nepse_floorsheet_pkey; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_floorsheet
    ADD CONSTRAINT nepse_floorsheet_pkey PRIMARY KEY (id);


--
-- Name: nepse_index_daily nepse_index_daily_pkey; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_index_daily
    ADD CONSTRAINT nepse_index_daily_pkey PRIMARY KEY (index_name, trade_date);


--
-- Name: nepse_index nepse_index_pkey; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_index
    ADD CONSTRAINT nepse_index_pkey PRIMARY KEY (id);


--
-- Name: nepse_intraday_tick nepse_intraday_tick_pkey; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_intraday_tick
    ADD CONSTRAINT nepse_intraday_tick_pkey PRIMARY KEY (symbol, tick_time);


--
-- Name: nepse_market_depth nepse_market_depth_pkey; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_market_depth
    ADD CONSTRAINT nepse_market_depth_pkey PRIMARY KEY (id);


--
-- Name: nepse_news nepse_news_pkey; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_news
    ADD CONSTRAINT nepse_news_pkey PRIMARY KEY (id);


--
-- Name: nepse_news nepse_news_url_key; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_news
    ADD CONSTRAINT nepse_news_url_key UNIQUE (url);


--
-- Name: nepse_sector_summary nepse_sector_summary_pkey; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_sector_summary
    ADD CONSTRAINT nepse_sector_summary_pkey PRIMARY KEY (id);


--
-- Name: nepse_security nepse_security_pkey; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_security
    ADD CONSTRAINT nepse_security_pkey PRIMARY KEY (security_id);


--
-- Name: nepse_stock_daily nepse_stock_daily_pkey; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_stock_daily
    ADD CONSTRAINT nepse_stock_daily_pkey PRIMARY KEY (symbol, trade_date);


--
-- Name: nepse_today_price nepse_today_price_pkey; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_today_price
    ADD CONSTRAINT nepse_today_price_pkey PRIMARY KEY (id);


--
-- Name: pipeline_run_logs pipeline_run_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.pipeline_run_logs
    ADD CONSTRAINT pipeline_run_logs_pkey PRIMARY KEY (id);


--
-- Name: research_backfill_state research_backfill_state_pkey; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.research_backfill_state
    ADD CONSTRAINT research_backfill_state_pkey PRIMARY KEY (dataset, symbol);


--
-- Name: historical_backfill_progress uq_historical_backfill_progress_source_date; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.historical_backfill_progress
    ADD CONSTRAINT uq_historical_backfill_progress_source_date UNIQUE (source, target_date);


--
-- Name: historical_backfill_urls uq_historical_backfill_urls_source_url; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.historical_backfill_urls
    ADD CONSTRAINT uq_historical_backfill_urls_source_url UNIQUE (source, url);


--
-- Name: nepse_floorsheet uq_nepse_floorsheet_contract; Type: CONSTRAINT; Schema: public; Owner: superset
--

ALTER TABLE ONLY public.nepse_floorsheet
    ADD CONSTRAINT uq_nepse_floorsheet_contract UNIQUE (contract_id, business_date);


--
-- Name: idx_historical_backfill_urls_source_status; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_historical_backfill_urls_source_status ON public.historical_backfill_urls USING btree (source, status);


--
-- Name: idx_historical_backfill_urls_source_status_rank; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_historical_backfill_urls_source_status_rank ON public.historical_backfill_urls USING btree (source, status, discovery_rank);


--
-- Name: idx_nepse_floorsheet_business_date; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_nepse_floorsheet_business_date ON public.nepse_floorsheet USING btree (business_date);


--
-- Name: idx_nepse_floorsheet_scraped_at; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_nepse_floorsheet_scraped_at ON public.nepse_floorsheet USING btree (scraped_at);


--
-- Name: idx_nepse_floorsheet_symbol; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_nepse_floorsheet_symbol ON public.nepse_floorsheet USING btree (symbol);


--
-- Name: idx_nepse_index_daily_trade_date; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_nepse_index_daily_trade_date ON public.nepse_index_daily USING btree (trade_date);


--
-- Name: idx_nepse_index_name; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_nepse_index_name ON public.nepse_index USING btree (index_name);


--
-- Name: idx_nepse_index_scraped_at; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_nepse_index_scraped_at ON public.nepse_index USING btree (scraped_at);


--
-- Name: idx_nepse_intraday_tick_tick_time; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_nepse_intraday_tick_tick_time ON public.nepse_intraday_tick USING btree (tick_time);


--
-- Name: idx_nepse_market_depth_scraped_at; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_nepse_market_depth_scraped_at ON public.nepse_market_depth USING btree (scraped_at);


--
-- Name: idx_nepse_market_depth_symbol; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_nepse_market_depth_symbol ON public.nepse_market_depth USING btree (symbol);


--
-- Name: idx_nepse_news_scraped_at; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_nepse_news_scraped_at ON public.nepse_news USING btree (scraped_at);


--
-- Name: idx_nepse_news_source; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_nepse_news_source ON public.nepse_news USING btree (source);


--
-- Name: idx_nepse_news_tier; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_nepse_news_tier ON public.nepse_news USING btree (portal_tier);


--
-- Name: idx_nepse_sector_summary_name; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_nepse_sector_summary_name ON public.nepse_sector_summary USING btree (sector_name);


--
-- Name: idx_nepse_sector_summary_scraped_at; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_nepse_sector_summary_scraped_at ON public.nepse_sector_summary USING btree (scraped_at);


--
-- Name: idx_nepse_security_symbol; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_nepse_security_symbol ON public.nepse_security USING btree (symbol);


--
-- Name: idx_nepse_stock_daily_trade_date; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_nepse_stock_daily_trade_date ON public.nepse_stock_daily USING btree (trade_date);


--
-- Name: idx_nepse_today_price_scraped_at; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_nepse_today_price_scraped_at ON public.nepse_today_price USING btree (scraped_at);


--
-- Name: idx_nepse_today_price_symbol; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_nepse_today_price_symbol ON public.nepse_today_price USING btree (symbol);


--
-- Name: idx_pipeline_run_logs_started_at; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_pipeline_run_logs_started_at ON public.pipeline_run_logs USING btree (started_at DESC);


--
-- Name: idx_pipeline_run_logs_status; Type: INDEX; Schema: public; Owner: superset
--

CREATE INDEX idx_pipeline_run_logs_status ON public.pipeline_run_logs USING btree (status);


--
-- PostgreSQL database dump complete
--

\unrestrict FuP0uqeWSMugtiJktLm4M44yG4N1d7z4jzIN8HYoUHumauSE5I9jZo7vNnLKcKh

