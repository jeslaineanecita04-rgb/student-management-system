--
-- PostgreSQL database dump
--

\restrict HWi9lAQ7hKj6ctJDmAOykTaJCUXgLSs8Jyv9ydxw4tJQSymi4JBt6jzAQSt7I1z

-- Dumped from database version 17.11
-- Dumped by pg_dump version 17.12

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: audit_log_entries; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.audit_log_entries (instance_id, id, payload, created_at, ip_address) FROM stdin;
\.


--
-- Data for Name: custom_oauth_providers; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.custom_oauth_providers (id, provider_type, identifier, name, client_id, client_secret, acceptable_client_ids, scopes, pkce_enabled, attribute_mapping, authorization_params, enabled, email_optional, issuer, discovery_url, skip_nonce_check, cached_discovery, discovery_cached_at, authorization_url, token_url, userinfo_url, jwks_uri, created_at, updated_at, custom_claims_allowlist, client_auth_method, client_assertion_audience) FROM stdin;
\.


--
-- Data for Name: flow_state; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.flow_state (id, user_id, auth_code, code_challenge_method, code_challenge, provider_type, provider_access_token, provider_refresh_token, created_at, updated_at, authentication_method, auth_code_issued_at, invite_token, referrer, oauth_client_state_id, linking_target_id, email_optional) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, invited_at, confirmation_token, confirmation_sent_at, recovery_token, recovery_sent_at, email_change_token_new, email_change, email_change_sent_at, last_sign_in_at, raw_app_meta_data, raw_user_meta_data, is_super_admin, created_at, updated_at, phone, phone_confirmed_at, phone_change, phone_change_token, phone_change_sent_at, email_change_token_current, email_change_confirm_status, banned_until, reauthentication_token, reauthentication_sent_at, is_sso_user, deleted_at, is_anonymous) FROM stdin;
00000000-0000-0000-0000-000000000000	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	authenticated	authenticated	joshsiva09@gmail.com	$2a$10$D1c8RlvqlUZ2MPHRHyf.LO3NOZPuq0yCxDxEtcMxSVEYa8RByPVuC	2026-12-07 04:21:24.558032+00	\N		\N		\N			\N	\N	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-12-07 04:21:24.518022+00	2026-12-07 04:21:24.558992+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	83d7076b-c8c5-4790-b14c-2b87475f32e7	authenticated	authenticated	jeslaineanecita04@gmail.com	$2a$10$fmi0uf3i.tJhAdXHmsbc3.oJHlRqABYJ24tRqF7edqC6AN9bXSau2	2026-12-07 04:22:48.513194+00	\N		\N		\N			\N	\N	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-12-07 04:22:48.509445+00	2026-12-07 04:22:48.513999+00	\N	\N			\N		0	\N		\N	f	\N	f
\.


--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.identities (provider_id, user_id, identity_data, provider, last_sign_in_at, created_at, updated_at, id) FROM stdin;
2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	{"sub": "2228f6c0-4fc4-47a0-a092-5e000a06ab5f", "email": "joshsiva09@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-12-07 04:21:24.550631+00	2026-12-07 04:21:24.550736+00	2026-12-07 04:21:24.550736+00	2bc3c8d4-3dde-438e-8503-c06275fba0a9
83d7076b-c8c5-4790-b14c-2b87475f32e7	83d7076b-c8c5-4790-b14c-2b87475f32e7	{"sub": "83d7076b-c8c5-4790-b14c-2b87475f32e7", "email": "jeslaineanecita04@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-12-07 04:22:48.511013+00	2026-12-07 04:22:48.511061+00	2026-12-07 04:22:48.511061+00	2c11f8be-54ec-482e-bc6c-664e71d898a8
\.


--
-- Data for Name: instances; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.instances (id, uuid, raw_base_config, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.oauth_clients (id, client_secret_hash, registration_type, redirect_uris, grant_types, client_name, client_uri, logo_uri, created_at, updated_at, deleted_at, client_type, token_endpoint_auth_method) FROM stdin;
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.sessions (id, user_id, created_at, updated_at, factor_id, aal, not_after, refreshed_at, user_agent, ip, tag, oauth_client_id, refresh_token_hmac_key, refresh_token_counter, scopes) FROM stdin;
\.


--
-- Data for Name: mfa_amr_claims; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.mfa_amr_claims (session_id, created_at, updated_at, authentication_method, id) FROM stdin;
\.


--
-- Data for Name: mfa_factors; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.mfa_factors (id, user_id, friendly_name, factor_type, status, created_at, updated_at, secret, phone, last_challenged_at, web_authn_credential, web_authn_aaguid, last_webauthn_challenge_data) FROM stdin;
\.


--
-- Data for Name: mfa_challenges; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.mfa_challenges (id, factor_id, created_at, verified_at, ip_address, otp_code, web_authn_session_data) FROM stdin;
\.


--
-- Data for Name: mfa_recovery_code_sets; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.mfa_recovery_code_sets (id, user_id, mfa_factor_id, failed_verification_count, verification_locked_until, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: mfa_recovery_codes; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.mfa_recovery_codes (id, mfa_recovery_code_set_id, code_hash, consumed_at, created_at) FROM stdin;
\.


--
-- Data for Name: oauth_authorizations; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.oauth_authorizations (id, authorization_id, client_id, user_id, redirect_uri, scope, state, resource, code_challenge, code_challenge_method, response_type, status, authorization_code, created_at, expires_at, approved_at, nonce) FROM stdin;
\.


--
-- Data for Name: oauth_client_states; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.oauth_client_states (id, provider_type, code_verifier, created_at) FROM stdin;
\.


--
-- Data for Name: oauth_consents; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.oauth_consents (id, user_id, client_id, scopes, granted_at, revoked_at) FROM stdin;
\.


--
-- Data for Name: one_time_tokens; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.one_time_tokens (id, user_id, token_type, token_hash, relates_to, created_at, updated_at, expires_at, link_token_hash) FROM stdin;
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.refresh_tokens (instance_id, id, token, user_id, revoked, created_at, updated_at, parent, session_id) FROM stdin;
\.


--
-- Data for Name: sso_providers; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.sso_providers (id, resource_id, created_at, updated_at, disabled) FROM stdin;
\.


--
-- Data for Name: saml_providers; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.saml_providers (id, sso_provider_id, entity_id, metadata_xml, metadata_url, attribute_mapping, created_at, updated_at, name_id_format, dedicated_scope) FROM stdin;
\.


--
-- Data for Name: saml_relay_states; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.saml_relay_states (id, sso_provider_id, request_id, for_email, redirect_to, created_at, updated_at, flow_state_id) FROM stdin;
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.schema_migrations (version) FROM stdin;
20171026211738
20171026211808
20171026211834
20180103212743
20180108183307
20180119214651
20180125194653
00
20210710035447
20210722035447
20210730183235
20210909172000
20210927181326
20211122151130
20211124214934
20211202183645
20220114185221
20220114185340
20220224000811
20220323170000
20220429102000
20220531120530
20220614074223
20220811173540
20221003041349
20221003041400
20221011041400
20221020193600
20221021073300
20221021082433
20221027105023
20221114143122
20221114143410
20221125140132
20221208132122
20221215195500
20221215195800
20221215195900
20230116124310
20230116124412
20230131181311
20230322519590
20230402418590
20230411005111
20230508135423
20230523124323
20230818113222
20230914180801
20231027141322
20231114161723
20231117164230
20240115144230
20240214120130
20240306115329
20240314092811
20240427152123
20240612123726
20240729123726
20240802193726
20240806073726
20241009103726
20250717082212
20250731150234
20250804100000
20250901200500
20250903112500
20250904133000
20250925093508
20251007112900
20251104100000
20251111201300
20251201000000
20260115000000
20260121000000
20260219120000
20260302000000
20260625000000
20260821000000
20260821010000
20260824000000
20260824000001
20260831180000
20260911120000
20261030120000
20261116120000
\.


--
-- Data for Name: scim_tokens; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.scim_tokens (id, sso_provider_id, token_hash, prefix, created_at, expires_at, revoked_at, last_used_at) FROM stdin;
\.


--
-- Data for Name: scim_users; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.scim_users (id, sso_provider_id, user_id, resource, created_at, updated_at, deleted_at) FROM stdin;
\.


--
-- Data for Name: sso_domains; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.sso_domains (id, sso_provider_id, domain, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: webauthn_challenges; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.webauthn_challenges (id, user_id, challenge_type, session_data, created_at, expires_at) FROM stdin;
\.


--
-- Data for Name: webauthn_credentials; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.webauthn_credentials (id, user_id, credential_id, public_key, attestation_type, aaguid, sign_count, transports, backup_eligible, backed_up, friendly_name, created_at, updated_at, last_used_at) FROM stdin;
\.


--
-- Data for Name: department; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.department (department_id, created_at, department_name) FROM stdin;
1	2026-09-09 02:10:06.00856+00	College of Informatics and Computing Innovations
2	2026-09-09 02:11:56.738208+00	College of informatics and Computing Innovations\n
3	2026-09-09 02:12:44.00149+00	College of Business in Sustainable Development
4	2026-09-09 02:13:02.646309+00	College of education
5	2026-09-09 02:13:22.641766+00	College of Education
6	2026-09-09 02:14:19.052089+00	College of Business in Sustainable Development
7	2026-09-09 02:14:59.470012+00	College of Business in Sustainable Development
8	2026-09-09 02:15:18.825464+00	College of Justice System
9	2026-09-09 02:15:54.103244+00	College of Health Sciences
10	2026-09-09 02:16:18.425404+00	College of Agriculture
\.


--
-- Data for Name: courses; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.courses (course_id, created_at, course_code, course_name, department_id) FROM stdin;
1	2026-09-06 11:46:52.850302+00	BSIT	Bachelor of Science in Information Technology	1
2	2026-09-06 11:46:52.850302+00	BSCS	Bachelor of Science in Computer Science	2
3	2026-09-06 11:46:52.850302+00	BSBA	Bachelor of Science in Business Administration	3
4	2026-09-06 11:46:52.850302+00	BSEd	Bachelor of Secondary Education	4
5	2026-09-06 11:46:52.850302+00	BEEd	Bachelor of Elementary Education	5
6	2026-09-06 11:46:52.850302+00	BSHM	Bachelor of Science in Hospitality Management	6
7	2026-09-06 11:46:52.850302+00	BSTM	Bachelor of Science in Tourism Management	7
8	2026-09-06 11:46:52.850302+00	BSCRIM	Bachelor of Science in Criminology	8
9	2026-09-06 11:46:52.850302+00	BSN	Bachelor of Science in Nursing	9
10	2026-09-06 11:46:52.850302+00	BSAg	Bachelor of Science in Agriculture	10
\.


--
-- Data for Name: students; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.students (student_id, student_no, first_name, last_name, course, year_level, email, course_id, created_by, updated_at) FROM stdin;
1	2025-001 	Updated	Dela Cruz	BSHM	2	juan.delacruz01@email.com	6	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
2	2025-002\n	Maria	Santos\n\n\n	BSIT\n\n\n	2	maria.santos44@email.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
3	2025-003\n\n	Carlo\n\n	Reyes\n\n	BSIT\n\n	3	carlo.reyes211@email.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
4	2025-004	Jeslaine	Anecita	BSIT	4	jeslaine.anecita@email.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
5	2026-001	Juan	Dela Cruz	BSIT	1	juan.delacruz@email.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
6	2026-002	Maria	Santos	BSIT	2	maria.santos@email.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
7	2026-003	Carlo	Reyes	BSCS	3	carlo.reyes@email.com	2	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
8	2026-004	Angela	Garcia	BSIT	1	angela.garcia@email.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
9	2026-005	Miguel	Torres	BSBA	4	miguel.torres@email.com	3	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
10	2026-006	Sofia	Mendoza	BSIT	2	sofia.mendoza@email.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
11	2026-007	Daniel	Cruz	BSCS	3	daniel.cruz@email.com	2	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
12	2026-008	Andrea	Ramos	BSIT	4	andrea.ramos@email.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
13	2026-009	Mark	Navarro	BSBA	2	mark.navarro@email.com	3	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
14	2026-010	Jasmine	Flores	BSIT	1	jasmine.flores@email.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
15	2026-011	Paolo	Aquino	BSCS	4	paolo.aquino@email.com	2	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
16	2026-012	Nicole	Castillo	BSIT	3	nicole.castillo@email.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
17	2026-013	Kevin	Villanueva	BSBA	1	kevin.villanueva@email.com	3	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
18	2026-014	Patricia	Morales	BSIT	2	patricia.morales@email.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
19	2026-015	Ryan	Fernandez	BSCS	3	ryan.fernandez@email.com	2	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
20	2026-016	Camille	Bautista	BSIT	4	camille.bautista@email.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
21	2026-017	Jerome	Salazar	BSBA	2	jerome.salazar@email.com	3	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
22	2026-018	Christine	Rivera	BSIT	1	christine.rivera@email.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
23	2026-019	Joshua	Gonzales	BSCS	4	joshua.gonzales@email.com	2	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
24	2026-020	Elaine	Manalo	BSIT	3	elaine.manalo@email.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
25	2026-021	Nathan	Domingo	BSBA	4	nathan.domingo@email.com	3	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
26	2026-022	Beatrice	Valdez	BSIT	2	beatrice.valdez@email.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
27	2026-023	Gabriel	Magsaysay	BSCS	1	gabriel.magsaysay@email.com	2	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
28	2026-024	Trisha	Lorenzo	BSIT	4	trisha.lorenzo@email.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
29	2026-025	Adrian	Mercado	BSBA	3	adrian.mercado@email.com	3	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
30	2026-026	Hannah	Pascual	BSIT	1	hannah.pascual@email.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
31	2026-027	Luis	Sarmiento	BSCS	2	luis.sarmiento@email.com	2	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
32	2026-028	Monica	Estrada	BSIT	3	monica.estrada@email.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
33	2026-029	Francis	Padilla	BSBA	4	francis.padilla@email.com	3	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
34	2026-030	Isabel	Tan	BSIT	2	isabel.tan@email.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
35	2026-0224	Kitzs B.	Aberde	BIST	3	kitzaberde@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
36	2026-0225	Dave C.	Amonoy	BIST	3	daveamonoy@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
37	2026-0226	Gabby L.	Casuyon	BSIT	3	abbycasuyon@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
38	2026-0227	Sean Fredrick 	Catalan	BSIT	3	seanfredrickcatalan@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
39	2026-0228	Kent Jhon P.	Dagohoy	BSIT	3	kenthdagohoy@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
40	2026-0229	Julito M.	Daguro	BSIT	3	julitodaguro@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
41	2026-0230	John Paul S.	Dato-on	BSIT	3	johnpauldatoon@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
42	2026-0231	Cris Ivan D.	Dayatan	BSIT	3	crisivandayatan@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
43	24-0113	Rey Jolar G.	Flores	BSIT	3	reyjolarflores8@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
44	24-0217	Kaizer L.	Lagamon	BSIT	3	lagamonkaizer@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
45	24-0268	Ken Jay A.	Latumbo	BSIT	3	kejayasiong25@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
46	2026-0269	Paul John A.	Ortizo	BSIT	3	pauljohnortizo@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
47	2026-0270	Jhan Symel V.	Pangantihon	BSIT	3	jansymelpangantihon@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
48	24-0282	Gilbert C.	Pelagio	BSIT	3	gilbertpelagio858@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
49	2026-0273	Cel John D.	Percia	BSIT	3	celjohnpercia@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
50	2026-0274	Wilfred A.	Quimba	BSIT	3	wilfredquimba@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
51	2026-0275	Josh E.	Siva	BSIT	3	joshsiva@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
52	2026-0276	John Lloyd L.	Sugano	BSIT	3	jhonlloydsugano@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
53	2026-0277	John Paul A.	Villamor	BSIT	3	jhonpaulvillamor@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
54	24-0419	Jeslaine G.	Anecita	BSIT	3	jeslaineanecita04@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
55	24-0231	Marivell C.	Aspera	BSIT	3	marivellaspera7@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
56	2026-0278	Justine P.	Berja	BSIT	3	justineberja@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
57	2026-0279	Clares D.	Calde	BSIT	3	clarescalde@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
58	2026-0280	Jewel Mae M.	Clavines	BSIT	3	jewelmaeclavines@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
59	2026-0281	Althea Mae S.	Cuentro	BSIT	3	altheamaecuentro@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
60	2026-0282	Leah Jane C.	Dangautan	BSIT	3	lheeyajanne15@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
61	2026-0283	Angel Trecia Mae D.	Datoon	BSIT	3	angeltreciamaedatoon@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
62	24-0365	Killy J.	De La Cruz	BSIT	3	killydelacruz@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
63	1016-0284	Eleza Mae P.	Dela Cruz	BSIT	3	elezamaedelacruz@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
64	24-0020	Jelan A.	Dequiso	BSIT	3	Jelandequiso96@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
65	2026-0285	Kiezil Joeve	Donasco	BSIT	3	kiezeljoevedonasco@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
66	2026-0286	Kathleen Loraine	Fabillo	BSIT	3	kathleenlorainefabillo@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
67	2026-0287	Rhoda 	Gajeto	BSIT	3	rhodagajeto@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
68	24-0127	Hope Joy D.	Hechanova	BSIT	3	hopejoyhechanova14@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
69	24-0186	Myrtel Abigael	Lubas	BSIT	3	lubasmyrtelabigael@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
70	24-0422	Angelica A.	Magno	BSIT	3	magnoangelica097@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
71	2026-0288	Angel	Montila	BSIT	3	angelmontinola@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
72	2026-0290	Regine S.	Notada	BSIT	3	reginenotada@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
73	24-0222	Kristen	Palorma	BSIT	3	tintinpalorma@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
74	24-0038	Eden Marie	Pentojo	BSIT	3	edepentojo98@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
75	24-170	Ysmien	Sayosa	BSIT	3	sayosaysmien0@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
76	2026-0291	Rowela Marie R.	Tipo	BSIT	3	rowelatipo@gmail.com	1	2228f6c0-4fc4-47a0-a092-5e000a06ab5f	2026-12-07 04:56:27.657873+00
77	24-0249	Eron	Tanquerido	BSIT	3	erontanqueridoronron@gmail.com	1	83d7076b-c8c5-4790-b14c-2b87475f32e7	2026-12-07 04:56:27.657873+00
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: realtime; Owner: -
--

COPY realtime.schema_migrations (version, inserted_at) FROM stdin;
20211116024918	2026-08-05 01:38:06
20211116045059	2026-08-05 01:38:06
20211116050929	2026-08-05 01:38:06
20211116051442	2026-08-05 01:38:06
20211116212300	2026-08-05 01:38:06
20211116213355	2026-08-05 01:38:06
20211116213934	2026-08-05 01:38:06
20211116214523	2026-08-05 01:38:06
20211122062447	2026-08-05 01:38:06
20211124070109	2026-08-05 01:38:06
20211202204204	2026-08-05 01:38:06
20211202204605	2026-08-05 01:38:06
20211210212804	2026-08-05 01:38:06
20211228014915	2026-08-05 01:38:06
20220107221237	2026-08-05 01:38:06
20220228202821	2026-08-05 01:38:06
20220312004840	2026-08-05 01:38:06
20220603231003	2026-08-05 01:38:06
20220603232444	2026-08-05 01:38:06
20220615214548	2026-08-05 01:38:06
20220712093339	2026-08-05 01:38:06
20220908172859	2026-08-05 01:38:06
20220916233421	2026-08-05 01:38:06
20230119133233	2026-08-05 01:38:06
20230128025114	2026-08-05 01:38:06
20230128025212	2026-08-05 01:38:06
20230227211149	2026-08-05 01:38:06
20230228184745	2026-08-05 01:38:06
20230308225145	2026-08-05 01:38:06
20230328144023	2026-08-05 01:38:06
20231018144023	2026-08-05 01:38:06
20231204144023	2026-08-05 01:38:06
20231204144024	2026-08-05 01:38:06
20231204144025	2026-08-05 01:38:06
20240108234812	2026-08-05 01:38:06
20240109165339	2026-08-05 01:38:06
20240227174441	2026-08-05 01:38:06
20240311171622	2026-08-05 01:38:06
20240321100241	2026-08-05 01:38:06
20240401105812	2026-08-05 01:38:06
20240418121054	2026-08-05 01:38:06
20240523004032	2026-08-05 01:38:06
20240618124746	2026-08-05 01:38:06
20240801235015	2026-08-05 01:38:06
20240805133720	2026-08-05 01:38:06
20240827160934	2026-08-05 01:38:06
20240919163303	2026-08-05 01:38:06
20240919163305	2026-08-05 01:38:06
20241019105805	2026-08-05 01:38:06
20241030150047	2026-08-05 01:38:06
20241108114728	2026-08-05 01:38:06
20241121104152	2026-08-05 01:38:06
20241130184212	2026-08-05 01:38:06
20241220035512	2026-08-05 01:38:06
20241220123912	2026-08-05 01:38:06
20241224161212	2026-08-05 01:38:06
20250107150512	2026-08-05 01:38:06
20250110162412	2026-08-05 01:38:06
20250123174212	2026-08-05 01:38:06
20250128220012	2026-08-05 01:38:06
20250506224012	2026-08-05 01:38:06
20250523164012	2026-08-05 01:38:06
20250714121412	2026-08-05 01:38:06
20250905041441	2026-08-05 01:38:06
20251103001201	2026-08-05 01:38:06
20251120212548	2026-08-05 01:38:06
20251120215549	2026-08-05 01:38:06
20260218120000	2026-08-05 01:38:06
20260326120000	2026-08-05 01:38:06
20260514120000	2026-08-05 01:38:06
20260527120000	2026-08-05 01:38:06
20260528120000	2026-08-05 01:38:06
20260603120000	2026-08-05 01:38:06
20260605120000	2026-08-05 01:38:06
20260606110000	2026-08-05 01:38:06
20260616120000	2026-08-05 01:38:06
20260624120000	2026-08-05 01:38:06
20260626120000	2026-08-05 01:38:06
20260706120000	2026-08-05 01:38:06
20260707120000	2026-08-05 01:38:06
20260709120000	2026-08-05 01:38:06
20260714120000	2026-09-06 11:12:46
20260827120000	2026-09-16 05:30:58
20260914120000	2026-10-12 01:49:08
20260916120000	2026-10-12 01:49:09
20260922120000	2026-10-12 01:49:10
20260925120000	2026-10-12 01:49:11
20260928120000	2026-10-12 01:49:12
20261002120000	2026-10-12 01:49:13
20261007120000	2026-12-07 01:37:40
20261008120000	2026-12-07 01:37:41
20261009120000	2026-12-07 01:37:42
20261022120000	2026-12-07 01:37:42
20261027120000	2026-12-07 01:37:44
20261029120000	2026-12-07 01:37:44
20261103130000	2026-12-07 01:37:45
20261107120000	2026-12-07 01:37:46
20261111120000	2026-12-07 01:37:47
\.


--
-- Data for Name: subscription; Type: TABLE DATA; Schema: realtime; Owner: -
--

COPY realtime.subscription (id, subscription_id, entity, filters, claims, created_at, action_filter, selected_columns) FROM stdin;
\.


--
-- Data for Name: buckets; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.buckets (id, name, owner, created_at, updated_at, public, avif_autodetection, file_size_limit, allowed_mime_types, owner_id, type, versioning_status, lifecycle_configuration, lifecycle_configuration_generation) FROM stdin;
\.


--
-- Data for Name: bucket_lifecycle_states; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.bucket_lifecycle_states (bucket_id, generation, next_run_at, claim_id, claim_until, continuation, last_started_at, last_completed_at, last_success_at, last_result, failure_count, last_error, updated_at) FROM stdin;
\.


--
-- Data for Name: buckets_analytics; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.buckets_analytics (name, type, format, created_at, updated_at, id, deleted_at) FROM stdin;
\.


--
-- Data for Name: buckets_vectors; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.buckets_vectors (id, type, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: lifecycle_abandoned_artifacts; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.lifecycle_abandoned_artifacts (bucket_id, key, name, version, attempted_at) FROM stdin;
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.migrations (id, name, hash, executed_at) FROM stdin;
0	create-migrations-table	e18db593bcde2aca2a408c4d1100f6abba2195df	2026-08-04 22:34:37.639227
1	initialmigration	6ab16121fbaa08bbd11b712d05f358f9b555d777	2026-08-04 22:34:37.685843
3	pathtoken-column	2cb1b0004b817b29d5b0a971af16bafeede4b70d	2026-08-04 22:34:37.721705
4	add-migrations-rls	427c5b63fe1c5937495d9c635c263ee7a5905058	2026-08-04 22:34:37.735095
5	add-size-functions	79e081a1455b63666c1294a440f8ad4b1e6a7f84	2026-08-04 22:34:37.74163
6	change-column-name-in-get-size	ded78e2f1b5d7e616117897e6443a925965b30d2	2026-08-04 22:34:37.74956
7	add-rls-to-buckets	e7e7f86adbc51049f341dfe8d30256c1abca17aa	2026-08-04 22:34:37.756326
8	add-public-to-buckets	fd670db39ed65f9d08b01db09d6202503ca2bab3	2026-08-04 22:34:37.762615
9	fix-search-function	af597a1b590c70519b464a4ab3be54490712796b	2026-08-04 22:34:37.769127
10	search-files-search-function	b595f05e92f7e91211af1bbfe9c6a13bb3391e16	2026-08-04 22:34:37.775601
11	add-trigger-to-auto-update-updated_at-column	7425bdb14366d1739fa8a18c83100636d74dcaa2	2026-08-04 22:34:37.784847
12	add-automatic-avif-detection-flag	8e92e1266eb29518b6a4c5313ab8f29dd0d08df9	2026-08-04 22:34:37.791671
13	add-bucket-custom-limits	cce962054138135cd9a8c4bcd531598684b25e7d	2026-08-04 22:34:37.798353
14	use-bytes-for-max-size	941c41b346f9802b411f06f30e972ad4744dad27	2026-08-04 22:34:37.805003
15	add-can-insert-object-function	934146bc38ead475f4ef4b555c524ee5d66799e5	2026-08-04 22:34:37.832111
16	add-version	76debf38d3fd07dcfc747ca49096457d95b1221b	2026-08-04 22:34:37.860577
17	drop-owner-foreign-key	f1cbb288f1b7a4c1eb8c38504b80ae2a0153d101	2026-08-04 22:34:37.880309
18	add_owner_id_column_deprecate_owner	e7a511b379110b08e2f214be852c35414749fe66	2026-08-04 22:34:37.906617
19	alter-default-value-objects-id	02e5e22a78626187e00d173dc45f58fa66a4f043	2026-08-04 22:34:37.91862
20	list-objects-with-delimiter	cd694ae708e51ba82bf012bba00caf4f3b6393b7	2026-08-04 22:34:37.961094
21	s3-multipart-uploads	8c804d4a566c40cd1e4cc5b3725a664a9303657f	2026-08-04 22:34:37.985126
22	s3-multipart-uploads-big-ints	9737dc258d2397953c9953d9b86920b8be0cdb73	2026-08-04 22:34:38.010955
23	optimize-search-function	9d7e604cddc4b56a5422dc68c9313f4a1b6f132c	2026-08-04 22:34:38.09166
24	operation-function	8312e37c2bf9e76bbe841aa5fda889206d2bf8aa	2026-08-04 22:34:38.15804
25	custom-metadata	d974c6057c3db1c1f847afa0e291e6165693b990	2026-08-04 22:34:38.198777
26	objects-prefixes	215cabcb7f78121892a5a2037a09fedf9a1ae322	2026-08-04 22:34:38.251004
27	search-v2	859ba38092ac96eb3964d83bf53ccc0b141663a6	2026-08-04 22:34:38.27451
28	object-bucket-name-sorting	c73a2b5b5d4041e39705814fd3a1b95502d38ce4	2026-08-04 22:34:38.28241
29	create-prefixes	ad2c1207f76703d11a9f9007f821620017a66c21	2026-08-04 22:34:38.292998
30	update-object-levels	2be814ff05c8252fdfdc7cfb4b7f5c7e17f0bed6	2026-08-04 22:34:38.301973
31	objects-level-index	b40367c14c3440ec75f19bbce2d71e914ddd3da0	2026-08-04 22:34:38.308307
32	backward-compatible-index-on-objects	e0c37182b0f7aee3efd823298fb3c76f1042c0f7	2026-08-04 22:34:38.314991
33	backward-compatible-index-on-prefixes	b480e99ed951e0900f033ec4eb34b5bdcb4e3d49	2026-08-04 22:34:38.321215
34	optimize-search-function-v1	ca80a3dc7bfef894df17108785ce29a7fc8ee456	2026-08-04 22:34:38.328273
35	add-insert-trigger-prefixes	458fe0ffd07ec53f5e3ce9df51bfdf4861929ccc	2026-08-04 22:34:38.334683
36	optimise-existing-functions	6ae5fca6af5c55abe95369cd4f93985d1814ca8f	2026-08-04 22:34:38.340754
37	add-bucket-name-length-trigger	3944135b4e3e8b22d6d4cbb568fe3b0b51df15c1	2026-08-04 22:34:38.34773
38	iceberg-catalog-flag-on-buckets	02716b81ceec9705aed84aa1501657095b32e5c5	2026-08-04 22:34:38.354818
39	add-search-v2-sort-support	6706c5f2928846abee18461279799ad12b279b78	2026-08-04 22:34:38.367984
40	fix-prefix-race-conditions-optimized	7ad69982ae2d372b21f48fc4829ae9752c518f6b	2026-08-04 22:34:38.374904
41	add-object-level-update-trigger	07fcf1a22165849b7a029deed059ffcde08d1ae0	2026-08-04 22:34:38.381259
42	rollback-prefix-triggers	771479077764adc09e2ea2043eb627503c034cd4	2026-08-04 22:34:38.387791
43	fix-object-level	84b35d6caca9d937478ad8a797491f38b8c2979f	2026-08-04 22:34:38.394204
44	vector-bucket-type	99c20c0ffd52bb1ff1f32fb992f3b351e3ef8fb3	2026-08-04 22:34:38.401084
45	vector-buckets	049e27196d77a7cb76497a85afae669d8b230953	2026-08-04 22:34:38.408369
46	buckets-objects-grants	fedeb96d60fefd8e02ab3ded9fbde05632f84aed	2026-08-04 22:34:38.436525
47	iceberg-table-metadata	649df56855c24d8b36dd4cc1aeb8251aa9ad42c2	2026-08-04 22:34:38.45902
48	iceberg-catalog-ids	e0e8b460c609b9999ccd0df9ad14294613eed939	2026-08-04 22:34:38.473352
49	buckets-objects-grants-postgres	072b1195d0d5a2f888af6b2302a1938dd94b8b3d	2026-08-04 22:34:38.500189
50	search-v2-optimised	6323ac4f850aa14e7387eb32102869578b5bd478	2026-08-04 22:34:38.508613
51	index-backward-compatible-search	2ee395d433f76e38bcd3856debaf6e0e5b674011	2026-08-04 22:34:38.909563
52	drop-not-used-indexes-and-functions	5cc44c8696749ac11dd0dc37f2a3802075f3a171	2026-08-04 22:34:38.914368
53	drop-index-lower-name	d0cb18777d9e2a98ebe0bc5cc7a42e57ebe41854	2026-08-04 22:34:38.931553
54	drop-index-object-level	6289e048b1472da17c31a7eba1ded625a6457e67	2026-08-04 22:34:38.935694
55	prevent-direct-deletes	262a4798d5e0f2e7c8970232e03ce8be695d5819	2026-08-04 22:34:38.937644
56	fix-optimized-search-function	b823ed1e418101032fa01374edc9a436e54e3ed4	2026-08-04 22:34:38.946636
57	s3-multipart-uploads-metadata	f127886e00d1b374fadbc7c6b31e09336aad5287	2026-08-04 22:34:38.955744
58	operation-ergonomics	00ca5d483b3fe0d522133d9002ccc5df98365120	2026-08-04 22:34:38.971487
59	drop-unused-functions	38456f13e39691c2bbb4b5151d0d1cdbabd4a8c4	2026-08-04 22:34:38.99308
60	optimize-existing-functions-again	db35e1c91a9201e59f4fef8d972c2f277d68b157	2026-08-04 22:34:39.001491
61	mark-filename-immutable	fe0096517ae9d60aaec1d110172ba9036dc66bb7	2026-08-12 01:28:12.09941
63	fix-search-name-relative-to-prefix	c7485e417624f795ce8bb2da21927f48e088904d	2026-08-24 01:46:04.396996
64	fix-search-by-timestamp-sqli	0af424ecd388a39bb1645184b222185a12149675	2026-08-24 01:46:04.416147
66	objects-current-version-index	191466c93aa2c46a00e36505577c5fcab8d7cb4b	2026-09-09 01:12:27.662645
67	objects-null-version-index	15bfe8c35b66642b6c78ba60060fa8793bd2207a	2026-09-09 01:12:27.675049
65	objects-key-version-index	da319c4b89ba800ce795d1b699f3a70675138058	2026-09-09 01:12:27.648016
68	bucket-lifecycle-configuration	3c08f6f889922f399519722a932b51007c11bebc	2026-10-12 01:39:40.974251
69	validate-bucket-lifecycle-constraints	4febacaaaa0e61e2b783bef081fe03a287e65eb3	2026-10-12 01:39:41.042939
70	list-objects-with-versions	5c17c3777616cd8d7b18b82835525fa3205af57b	2026-10-12 01:39:41.055557
71	objects-delete-marker-index	6d14858e66c66f8d6accf8a2630aefd1527fddba	2026-10-12 01:39:41.256514
2	storage-schema	cdc19a79b298ce37cc730487821a1a7b06b98105	2026-08-04 22:34:37.692283
62	object-versioning-core	c6567e688f8c4a76887e7c1b117b2d58f4feccba	2026-08-24 01:46:04.362472
72	drop-bucketid-objname-index	302beb09e1b469d7d4db19566f2389d280b64aa3	2026-10-12 01:39:41.268299
73	revoke-grants-to-unused-operations	ba9244051be09f22f714fc0170a2539f8b5f0e68	2026-10-14 01:12:10.134102
74	unlock-object-versioning	dacb58ecb37678de855505b3e1c5aec0d5df7894	2026-11-16 02:09:51.506753
75	enforce-bucket-lifecycle-update-role	8454a556116c985db857d3b99de94a31a68ad273	2026-11-16 02:09:51.538801
76	noncurrent-lifecycle	052cbe11956fd14b85861fc19537c0303b73010e	2026-11-16 02:09:51.543844
77	noncurrent-lifecycle-archived-order-index	d68b03438a987aa1324a0fca68f7078cb2ffb849	2026-11-16 02:09:51.899731
78	noncurrent-lifecycle-archived-due-index	c82ba0e577ec5c3496b1077ff385ce4645497698	2026-11-16 02:09:51.906778
79	lifecycle-writer-coordination	3b38458424d2099e6b2e3cb4233590060f527fe1	2026-11-16 02:09:51.90817
80	revoke-extra-lifecycle-postgres-grants	18cfbf5c5b356469e1e95f3aa1b59ba111d82a06	2026-11-16 02:09:51.927292
81	s3-multipart-uploads-parts-index	ffc7c8ec576435de8231e5d2f5b3f76679fde502	2026-12-07 01:37:56.812918
\.


--
-- Data for Name: objects; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.objects (id, bucket_id, name, owner, created_at, updated_at, last_accessed_at, metadata, version, owner_id, user_metadata, archived_at, is_delete_marker, is_versioned) FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.s3_multipart_uploads (id, in_progress_size, upload_signature, bucket_id, key, version, owner_id, created_at, user_metadata, metadata) FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads_parts; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.s3_multipart_uploads_parts (id, upload_id, size, part_number, bucket_id, key, etag, owner_id, version, created_at) FROM stdin;
\.


--
-- Data for Name: vector_indexes; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.vector_indexes (id, name, bucket_id, data_type, dimension, distance_metric, metadata_configuration, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: secrets; Type: TABLE DATA; Schema: vault; Owner: -
--

COPY vault.secrets (id, name, description, secret, key_id, nonce, created_at, updated_at) FROM stdin;
\.


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: auth; Owner: -
--

SELECT pg_catalog.setval('auth.refresh_tokens_id_seq', 1, false);


--
-- Name: course_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.course_id_seq', 10, true);


--
-- Name: department_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.department_id_seq', 10, true);


--
-- Name: students_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.students_id_seq', 77, true);


--
-- Name: subscription_id_seq; Type: SEQUENCE SET; Schema: realtime; Owner: -
--

SELECT pg_catalog.setval('realtime.subscription_id_seq', 1, false);


--
-- PostgreSQL database dump complete
--

\unrestrict HWi9lAQ7hKj6ctJDmAOykTaJCUXgLSs8Jyv9ydxw4tJQSymi4JBt6jzAQSt7I1z

