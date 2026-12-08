-- Index the same Unicode case fold as the people arm of the main search.
-- Keep the original index available to queries using the database's collation.
CREATE INDEX IF NOT EXISTS users_search_folded_name_trgm_idx
  ON users USING gin (lower(name COLLATE pg_catalog."pg_c_utf8") gin_trgm_ops);
