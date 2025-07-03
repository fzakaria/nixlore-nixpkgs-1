From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Thu, 03 Jul 2025 10:03:34 +0000
Message-ID: <411958.c3031671522@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3031671522
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411958`
Commit: `e7b8563c1ba9739e509bc3c7bc5f1cc315eca622`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- postgresql18Packages.cstore_fdw
- postgresql18Packages.pg_ed25519
- postgresql18Packages.pgvecto-rs
- postgresql18Packages.smlar

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :x: 25 packages failed to build:

- postgresql18Packages.citus
- postgresql18Packages.lantern
- postgresql18Packages.omnigres
- postgresql18Packages.pg_auto_failover
- postgresql18Packages.pg_bigm
- postgresql18Packages.pg_cron
- postgresql18Packages.pg_hll
- postgresql18Packages.pg_ivm
- postgresql18Packages.pg_net
- postgresql18Packages.pg_relusage
- postgresql18Packages.pg_squeeze
- postgresql18Packages.pgroonga
- postgresql18Packages.pgvector
- postgresql18Packages.pgvectorscale
- postgresql18Packages.pgx_ulid
- postgresql18Packages.plpgsql_check
- postgresql18Packages.plv8
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
- postgresql18Packages.rum
- postgresql18Packages.sqlite_fdw
- postgresql18Packages.tds_fdw
- postgresql18Packages.timescaledb
- postgresql18Packages.timescaledb-apache
- postgresql18Packages.timescaledb_toolkit

  :white_check_mark: 46 packages built:

- postgresql18Packages.anonymizer
- postgresql18Packages.apache_datasketches
- postgresql18Packages.h3-pg
- postgresql18Packages.hypopg
- postgresql18Packages.ip4r
- postgresql18Packages.jsonb_deep_sum
- postgresql18Packages.periods
- postgresql18Packages.pg-gvm
- postgresql18Packages.pg-semver
- postgresql18Packages.pg_byteamagic
- postgresql18Packages.pg_libversion
- postgresql18Packages.pg_partman
- postgresql18Packages.pg_rational
- postgresql18Packages.pg_repack
- postgresql18Packages.pg_roaringbitmap
- postgresql18Packages.pg_similarity
- postgresql18Packages.pg_tle
- postgresql18Packages.pg_topn
- postgresql18Packages.pg_uuidv7
- postgresql18Packages.pgddl
- postgresql18Packages.pgjwt
- postgresql18Packages.pgmq
- postgresql18Packages.pgrouting
- postgresql18Packages.pgsodium
- postgresql18Packages.pgsql-http
- postgresql18Packages.pgtap
- postgresql18Packages.plperl
- postgresql18Packages.plpython3
- postgresql18Packages.plr
- postgresql18Packages.pltcl
- postgresql18Packages.repmgr
- postgresql18Packages.system_stats
- postgresql18Packages.temporal_tables
- postgresql18Packages.tsja
- postgresql18Packages.wal2json
- postgresql_18
- postgresql_18.debug
- postgresql_18.dev
- postgresql_18.doc
- postgresql_18.jit
- postgresql_18.lib
- postgresql_18.man
- postgresql_18.plperl
- postgresql_18.plpython3
- postgresql_18.pltcl
- postgresql_18_jit
