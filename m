From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Sat, 05 Jul 2025 10:53:54 +0000
Message-ID: <411958.c3038765028@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3038765028
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411958`
Commit: `4cf2b78027ea8d498ee416f22bc94b199d31da44`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 24 packages failed to build:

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
- postgresql18Packages.plv8
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
- postgresql18Packages.rum
- postgresql18Packages.sqlite_fdw
- postgresql18Packages.tds_fdw
- postgresql18Packages.timescaledb
- postgresql18Packages.timescaledb-apache
- postgresql18Packages.timescaledb_toolkit

  :white_check_mark: 47 packages built:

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
- postgresql18Packages.plpgsql_check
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

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 24 packages failed to build:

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
- postgresql18Packages.plv8
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
- postgresql18Packages.rum
- postgresql18Packages.sqlite_fdw
- postgresql18Packages.tds_fdw
- postgresql18Packages.timescaledb
- postgresql18Packages.timescaledb-apache
- postgresql18Packages.timescaledb_toolkit

  :white_check_mark: 47 packages built:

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
- postgresql18Packages.plpgsql_check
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

---
### `x86_64-darwin`

  :x: 20 packages failed to build:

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
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
- postgresql18Packages.rum
- postgresql18Packages.sqlite_fdw
- postgresql18Packages.tds_fdw
- postgresql18Packages.timescaledb
- postgresql18Packages.timescaledb-apache

  :white_check_mark: 44 packages built:

- postgresql18Packages.anonymizer
- postgresql18Packages.apache_datasketches
- postgresql18Packages.h3-pg
- postgresql18Packages.hypopg
- postgresql18Packages.ip4r
- postgresql18Packages.jsonb_deep_sum
- postgresql18Packages.periods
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
- postgresql18Packages.plpgsql_check
- postgresql18Packages.plpython3
- postgresql18Packages.plr
- postgresql18Packages.pltcl
- postgresql18Packages.repmgr
- postgresql18Packages.system_stats
- postgresql18Packages.temporal_tables
- postgresql18Packages.wal2json
- postgresql_18
- postgresql_18.dev
- postgresql_18.doc
- postgresql_18.jit
- postgresql_18.lib
- postgresql_18.man
- postgresql_18.plperl
- postgresql_18.plpython3
- postgresql_18.pltcl
- postgresql_18_jit

---
### `aarch64-darwin`

  :x: 20 packages failed to build:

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
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
- postgresql18Packages.rum
- postgresql18Packages.sqlite_fdw
- postgresql18Packages.tds_fdw
- postgresql18Packages.timescaledb
- postgresql18Packages.timescaledb-apache

  :white_check_mark: 44 packages built:

- postgresql18Packages.anonymizer
- postgresql18Packages.apache_datasketches
- postgresql18Packages.h3-pg
- postgresql18Packages.hypopg
- postgresql18Packages.ip4r
- postgresql18Packages.jsonb_deep_sum
- postgresql18Packages.periods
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
- postgresql18Packages.plpgsql_check
- postgresql18Packages.plpython3
- postgresql18Packages.plr
- postgresql18Packages.pltcl
- postgresql18Packages.repmgr
- postgresql18Packages.system_stats
- postgresql18Packages.temporal_tables
- postgresql18Packages.wal2json
- postgresql_18
- postgresql_18.dev
- postgresql_18.doc
- postgresql_18.jit
- postgresql_18.lib
- postgresql_18.man
- postgresql_18.plperl
- postgresql_18.plpython3
- postgresql_18.pltcl
- postgresql_18_jit

---

Error logs: `x86_64-linux`

postgresql18Packages.citus
<pre>@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/pshwnh18pck6zzy7m8xnc5y9a4qm4bz6-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/mdvnni74rfs83hsr5h5p27mdsfiyffn7-0f28a69f12418d211ffba5f7ddd222fd0c47daeb.patch
patching file src/backend/distributed/cdc/Makefile.decoder
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/sh"
configure flags: --prefix=/nix/store/r9kqfajlfcfgann09lfams1a633imlcq-citus-13.0.3
checking for a sed that does not truncate output... /nix/store/pr318zsl44jdwpk9wk0sdrn19b6in7ah-gnused-4.9/bin/sed
checking for gawk... gawk
checking for flex... no
checking for pg_config... /nix/store/1pj8dd25z4isbs5rr0z35hj86vax3k48-pg_config/bin/pg_config
configure: error: Citus is not compatible with the detected PostgreSQL version 18.</pre>

postgresql18Packages.lantern
<pre>[ 69%] Building C object CMakeFiles/lantern.dir/src/hnsw/pqvec.c.o
[ 78%] Building CXX object CMakeFiles/lantern.dir/src/hnsw/usearch_storage.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
/build/source/lantern_hnsw/src/hnsw/delete.c:42:28: error: too few arguments to function call, single argument 'is_analyze' was not specified
   42 |         vacuum_delay_point();
      |         ~~~~~~~~~~~~~~~~~~ ^
/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server/commands/vacuum.h:364:13: note: 'vacuum_delay_point' declared here
  364 | extern void vacuum_delay_point(bool is_analyze);
      |             ^                  ~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/lantern.dir/build.make:121: CMakeFiles/lantern.dir/src/hnsw/delete.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:104: CMakeFiles/lantern.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

postgresql18Packages.omnigres
<pre>[ 94%] Built target omni_var
[ 94%] Built target omni_txn
[ 94%] Built target omni_vfs
[ 94%] Built target omni_xml
[ 94%] Built target omni_httpc
/build/source/extensions/omni_worker/handlers.cpp:104:2: warning: "POSIX semaphores may present a problem, see: https://github.com/boostorg/interprocess/issues/262" [-W#warnings]
  104 | #warning                                                                                           \
      |  ^
/build/source/extensions/omni_worker/omni_worker.cpp:192:17: warning: ISO C++11 does not allow conversion from string literal to 'char *' [-Wwritable-strings]
  192 |         .name = "omni_worker transaction hook",
      |                 ^
1 warning generated.
1 warning generated.
[ 94%] Linking CXX shared module omni_worker--0.1.1.so
[ 94%] Linking CXX static library libada_url.a
[ 94%] Built target ada_url
[ 94%] Built target omni_worker
[ 94%] Linking CXX shared module omni_sqlite--0.1.2.so
[ 94%] Built target omni_sqlite
make: *** [Makefile:146: all] Error 2</pre>

postgresql18Packages.pg_auto_failover
<pre>@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash
/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash: line 1: git: command not found
/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash: line 1: git: command not found
make -C src/monitor/ all
make[1]: Entering directory '/build/source/src/monitor'
clang -std=c99 -D_GNU_SOURCE -g -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Wformat -Wall -Werror=implicit-int -Werror=implicit-function-declaration -Werror=return-type -Wno-declaration-after-statement -Wno-missing-braces  -fPIC -fvisibility=hidden -std=c99 -Wall -Werror -Wno-unused-parameter -Iinclude -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include -g -I. -I./ -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/internal -I/nix/store/1bbi36a6x3dxkbg0lavcp7hkgp26kw5r-icu4c-76.1-dev/include  -I/nix/store/9k2l5pc8p2jfkhrr5jwvcqi3zs3hv12g-liburing-2.11-dev/include -D_GNU_SOURCE -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2 -I/nix/store/9i02h6l6ir617kpa5ybsv42g0jy94snr-lz4-1.10.0-dev/include -I/nix/store/j7srhraly1gf2zklj4wbdby02a1z7ckx-zstd-1.5.7-dev/include   -c -o conninfo.o conninfo.c
clang -std=c99 -D_GNU_SOURCE -g -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Wformat -Wall -Werror=implicit-int -Werror=implicit-function-declaration -Werror=return-type -Wno-declaration-after-statement -Wno-missing-braces  -fPIC -fvisibility=hidden -std=c99 -Wall -Werror -Wno-unused-parameter -Iinclude -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include -g -I. -I./ -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/internal -I/nix/store/1bbi36a6x3dxkbg0lavcp7hkgp26kw5r-icu4c-76.1-dev/include  -I/nix/store/9k2l5pc8p2jfkhrr5jwvcqi3zs3hv12g-liburing-2.11-dev/include -D_GNU_SOURCE -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2 -I/nix/store/9i02h6l6ir617kpa5ybsv42g0jy94snr-lz4-1.10.0-dev/include -I/nix/store/j7srhraly1gf2zklj4wbdby02a1z7ckx-zstd-1.5.7-dev/include   -c -o formation_metadata.o formation_metadata.c
clang -std=c99 -D_GNU_SOURCE -g -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Wformat -Wall -Werror=implicit-int -Werror=implicit-function-declaration -Werror=return-type -Wno-declaration-after-statement -Wno-missing-braces  -fPIC -fvisibility=hidden -std=c99 -Wall -Werror -Wno-unused-parameter -Iinclude -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include -g -I. -I./ -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/internal -I/nix/store/1bbi36a6x3dxkbg0lavcp7hkgp26kw5r-icu4c-76.1-dev/include  -I/nix/store/9k2l5pc8p2jfkhrr5jwvcqi3zs3hv12g-liburing-2.11-dev/include -D_GNU_SOURCE -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2 -I/nix/store/9i02h6l6ir617kpa5ybsv42g0jy94snr-lz4-1.10.0-dev/include -I/nix/store/j7srhraly1gf2zklj4wbdby02a1z7ckx-zstd-1.5.7-dev/include   -c -o group_state_machine.o group_state_machine.c
In file included from group_state_machine.c:24:
./version_compat.h:19:2: error: "Unknown or unsupported postgresql version"
   19 | #error "Unknown or unsupported postgresql version"
      |  ^
1 error generated.
make[1]: *** [<builtin>: group_state_machine.o] Error 1
make[1]: Leaving directory '/build/source/src/monitor'
make: *** [Makefile:142: monitor] Error 2</pre>

postgresql18Packages.pg_bigm
<pre>bigm_op.c:371:13: error: call to undeclared function 't_isspace'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  371 |                         else if (iswordchr(beginword))
      |                                  ^
bigm_op.c:158:24: note: expanded from macro 'iswordchr'
  158 | #define iswordchr(c)    (!t_isspace(c))
      |                           ^
bigm_op.c:414:8: error: call to undeclared function 't_isspace'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  414 |                         if (iswordchr(endword))
      |                             ^
bigm_op.c:158:24: note: expanded from macro 'iswordchr'
  158 | #define iswordchr(c)    (!t_isspace(c))
      |                           ^
bigm_op.c:442:13: error: call to undeclared function 't_isspace'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  442 |                         else if (iswordchr(endword))
      |                                  ^
bigm_op.c:158:24: note: expanded from macro 'iswordchr'
  158 | #define iswordchr(c)    (!t_isspace(c))
      |                           ^
5 errors generated.
make: *** [<builtin>: bigm_op.o] Error 1</pre>

postgresql18Packages.pg_cron
<pre>include/cron.h:273:8: error: no previous extern declaration for non-static variable 'StartTime' [-Werror,-Wmissing-variable-declarations]
  273 | time_t  StartTime;
      |         ^
include/cron.h:273:1: note: declare 'static' if the variable is not intended to be used outside of this translation unit
  273 | time_t  StartTime;
      | ^
include/cron.h:274:10: error: no previous extern declaration for non-static variable 'virtualTime' [-Werror,-Wmissing-variable-declarations]
  274 | time_min virtualTime;
      |          ^
include/cron.h:274:1: note: declare 'static' if the variable is not intended to be used outside of this translation unit
  274 | time_min virtualTime;
      | ^
include/cron.h:275:10: error: no previous extern declaration for non-static variable 'clockTime' [-Werror,-Wmissing-variable-declarations]
  275 | time_min clockTime;
      |          ^
include/cron.h:275:1: note: declare 'static' if the variable is not intended to be used outside of this translation unit
  275 | time_min clockTime;
      | ^
12 errors generated.
make: *** [<builtin>: src/pg_cron.o] Error 1</pre>

postgresql18Packages.pg_hll
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -fPIC -fvisibility=hidden -std=c99 -fPIC -Wall -Wextra -Werror -Wno-unused-parameter -Wno-implicit-fallthrough -Iinclude -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include -I. -I./ -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/internal -I/nix/store/1bbi36a6x3dxkbg0lavcp7hkgp26kw5r-icu4c-76.1-dev/include  -I/nix/store/9k2l5pc8p2jfkhrr5jwvcqi3zs3hv12g-liburing-2.11-dev/include -D_GNU_SOURCE -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2 -I/nix/store/9i02h6l6ir617kpa5ybsv42g0jy94snr-lz4-1.10.0-dev/include -I/nix/store/j7srhraly1gf2zklj4wbdby02a1z7ckx-zstd-1.5.7-dev/include   -c -o src/hll.o src/hll.c
src/hll.c:130:6: error: no previous extern declaration for non-static variable 'ForceGroupAgg' [-Werror,-Wmissing-variable-declarations]
  130 | bool ForceGroupAgg = false;
      |      ^
src/hll.c:130:1: note: declare 'static' if the variable is not intended to be used outside of this translation unit
  130 | bool ForceGroupAgg = false;
      | ^
/nix/store/jncfzfmyp2rw3mdbzlc95d6p3wywdjxp-clang-wrapper-19.1.7/resource-root/include/stdbool.h:24:14: note: expanded from macro 'bool'
   24 | #define bool _Bool
      |              ^
1 error generated.
make: *** [<builtin>: src/hll.o] Error 1</pre>

postgresql18Packages.pg_ivm
<pre>createas.c:1520:30: error: too few arguments to function call, expected 5, have 4
 1517 |                 if (CheckIndexCompatible(indexRel->rd_id,
      |                     ~~~~~~~~~~~~~~~~~~~~
 1518 |                                                                 index->accessMethod,
 1519 |                                                                 index->indexParams,
 1520 |                                                                 index->excludeOpNames))
      |                                                                                      ^
/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server/commands/defrem.h:45:13: note: 'CheckIndexCompatible' declared here
   45 | extern bool CheckIndexCompatible(Oid oldId,
      |             ^                    ~~~~~~~~~~
   46 |                                                                  const char *accessMethodName,
      |                                                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   47 |                                                                  const List *attributeList,
      |                                                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~
   48 |                                                                  const List *exclusionOpNames,
      |                                                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   49 |                                                                  bool isWithoutOverlaps);
      |                                                                  ~~~~~~~~~~~~~~~~~~~~~~
1 warning and 1 error generated.
make: *** [<builtin>: createas.o] Error 1</pre>

postgresql18Packages.pg_net
<pre>Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -std=c11 -Wextra -Wall -Werror -Wno-declaration-after-statement -Wno-vla -Wno-long-long -fPIC -fvisibility=hidden  -DEXTVERSION=\"0.16.0\" -I. -I./ -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/internal -I/nix/store/1bbi36a6x3dxkbg0lavcp7hkgp26kw5r-icu4c-76.1-dev/include  -I/nix/store/9k2l5pc8p2jfkhrr5jwvcqi3zs3hv12g-liburing-2.11-dev/include -D_GNU_SOURCE -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2 -I/nix/store/9i02h6l6ir617kpa5ybsv42g0jy94snr-lz4-1.10.0-dev/include -I/nix/store/j7srhraly1gf2zklj4wbdby02a1z7ckx-zstd-1.5.7-dev/include   -c -o src/core.o src/core.c
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -std=c11 -Wextra -Wall -Werror -Wno-declaration-after-statement -Wno-vla -Wno-long-long -fPIC -fvisibility=hidden  -DEXTVERSION=\"0.16.0\" -I. -I./ -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/internal -I/nix/store/1bbi36a6x3dxkbg0lavcp7hkgp26kw5r-icu4c-76.1-dev/include  -I/nix/store/9k2l5pc8p2jfkhrr5jwvcqi3zs3hv12g-liburing-2.11-dev/include -D_GNU_SOURCE -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2 -I/nix/store/9i02h6l6ir617kpa5ybsv42g0jy94snr-lz4-1.10.0-dev/include -I/nix/store/j7srhraly1gf2zklj4wbdby02a1z7ckx-zstd-1.5.7-dev/include   -c -o src/errors.o src/errors.c
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -std=c11 -Wextra -Wall -Werror -Wno-declaration-after-statement -Wno-vla -Wno-long-long -fPIC -fvisibility=hidden  -DEXTVERSION=\"0.16.0\" -I. -I./ -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/internal -I/nix/store/1bbi36a6x3dxkbg0lavcp7hkgp26kw5r-icu4c-76.1-dev/include  -I/nix/store/9k2l5pc8p2jfkhrr5jwvcqi3zs3hv12g-liburing-2.11-dev/include -D_GNU_SOURCE -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2 -I/nix/store/9i02h6l6ir617kpa5ybsv42g0jy94snr-lz4-1.10.0-dev/include -I/nix/store/j7srhraly1gf2zklj4wbdby02a1z7ckx-zstd-1.5.7-dev/include   -c -o src/event.o src/event.c
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -std=c11 -Wextra -Wall -Werror -Wno-declaration-after-statement -Wno-vla -Wno-long-long -fPIC -fvisibility=hidden  -DEXTVERSION=\"0.16.0\" -I. -I./ -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/internal -I/nix/store/1bbi36a6x3dxkbg0lavcp7hkgp26kw5r-icu4c-76.1-dev/include  -I/nix/store/9k2l5pc8p2jfkhrr5jwvcqi3zs3hv12g-liburing-2.11-dev/include -D_GNU_SOURCE -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2 -I/nix/store/9i02h6l6ir617kpa5ybsv42g0jy94snr-lz4-1.10.0-dev/include -I/nix/store/j7srhraly1gf2zklj4wbdby02a1z7ckx-zstd-1.5.7-dev/include   -c -o src/util.o src/util.c
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -std=c11 -Wextra -Wall -Werror -Wno-declaration-after-statement -Wno-vla -Wno-long-long -fPIC -fvisibility=hidden  -DEXTVERSION=\"0.16.0\" -I. -I./ -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/internal -I/nix/store/1bbi36a6x3dxkbg0lavcp7hkgp26kw5r-icu4c-76.1-dev/include  -I/nix/store/9k2l5pc8p2jfkhrr5jwvcqi3zs3hv12g-liburing-2.11-dev/include -D_GNU_SOURCE -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2 -I/nix/store/9i02h6l6ir617kpa5ybsv42g0jy94snr-lz4-1.10.0-dev/include -I/nix/store/j7srhraly1gf2zklj4wbdby02a1z7ckx-zstd-1.5.7-dev/include   -c -o src/worker.o src/worker.c
src/worker.c:32:48: error: expected function body after function declarator
   32 | PGDLLEXPORT void pg_net_worker(Datum main_arg) pg_attribute_noreturn();
      |                                                ^
src/worker.c:73:6: warning: no previous prototype for function 'pg_net_worker' [-Wmissing-prototypes]
   73 | void pg_net_worker(__attribute__ ((unused)) Datum main_arg) {
      |      ^
src/worker.c:73:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
   73 | void pg_net_worker(__attribute__ ((unused)) Datum main_arg) {
      | ^
      | static
1 warning and 1 error generated.
make: *** [<builtin>: src/worker.o] Error 1</pre>

postgresql18Packages.pg_relusage
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/4lr1kvz6m7c7rvprp99nasn99brxh6c3-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -fPIC -fvisibility=hidden -I. -I./ -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/internal -I/nix/store/1bbi36a6x3dxkbg0lavcp7hkgp26kw5r-icu4c-76.1-dev/include  -I/nix/store/9k2l5pc8p2jfkhrr5jwvcqi3zs3hv12g-liburing-2.11-dev/include -D_GNU_SOURCE -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2 -I/nix/store/9i02h6l6ir617kpa5ybsv42g0jy94snr-lz4-1.10.0-dev/include -I/nix/store/j7srhraly1gf2zklj4wbdby02a1z7ckx-zstd-1.5.7-dev/include   -c -o pg_relusage.o pg_relusage.c
pg_relusage.c:86:26: error: incompatible function pointer types assigning to 'ExecutorStart_hook_type' (aka 'bool (*)(struct QueryDesc *, int)') from 'void (QueryDesc *, int)' (aka 'void (struct QueryDesc *, int)') [-Wincompatible-function-pointer-types]
   86 |       ExecutorStart_hook = pg_relusage_ExecutorStart;
      |                          ^ ~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [<builtin>: pg_relusage.o] Error 1</pre>

postgresql18Packages.pg_squeeze
<pre>      |                                                                    ~~~~~~~~~~~~~~~~~~~~~
pg_squeeze.c:2056:69: error: too few arguments to function call, expected 6, have 5
 2056 |                 index_scan = index_beginscan(rel_src, cluster_idx, snap_hist, 0, 0);
      |                              ~~~~~~~~~~~~~~~                                      ^
/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server/access/genam.h:178:22: note: 'index_beginscan' declared here
  178 | extern IndexScanDesc index_beginscan(Relation heapRelation,
      |                      ^               ~~~~~~~~~~~~~~~~~~~~~~
  179 |                                                                          Relation indexRelation,
      |                                                                          ~~~~~~~~~~~~~~~~~~~~~~~
  180 |                                                                          Snapshot snapshot,
      |                                                                          ~~~~~~~~~~~~~~~~~~
  181 |                                                                          IndexScanInstrumentation *instrument,
      |                                                                          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  182 |                                                                          int nkeys, int norderbys);
      |                                                                          ~~~~~~~~~~~~~~~~~~~~~~~~
pg_squeeze.c:2436:39: error: no member named 'attrs' in 'struct TupleDescData'
 2436 |                 Form_pg_attribute attr = &tup_desc->attrs[i];
      |                                           ~~~~~~~~  ^
2 warnings and 3 errors generated.
make: *** [<builtin>: pg_squeeze.o] Error 1</pre>

postgresql18Packages.pgroonga
<pre>src/pgrn-query-expand.c:563:68: error: too few arguments to function call, expected 6, have 5
  562 |                 currentData.scan = index_beginscan(
      |                                    ~~~~~~~~~~~~~~~
  563 |                         currentData.table, index, currentData.snapshot, nKeys, nOrderBys);
      |                                                                                         ^
/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server/access/genam.h:178:22: note: 'index_beginscan' declared here
  178 | extern IndexScanDesc index_beginscan(Relation heapRelation,
      |                      ^               ~~~~~~~~~~~~~~~~~~~~~~
  179 |                                                                          Relation indexRelation,
      |                                                                          ~~~~~~~~~~~~~~~~~~~~~~~
  180 |                                                                          Snapshot snapshot,
      |                                                                          ~~~~~~~~~~~~~~~~~~
  181 |                                                                          IndexScanInstrumentation *instrument,
      |                                                                          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  182 |                                                                          int nkeys, int norderbys);
      |                                                                          ~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[1]: *** [<builtin>: src/pgrn-query-expand.o] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:2: all] Error 2</pre>

postgresql18Packages.pgvector
<pre>src/hnswvacuum.c:52:22: error: too few arguments to function call, single argument 'is_analyze' was not specified
   52 |                 vacuum_delay_point();
      |                 ~~~~~~~~~~~~~~~~~~ ^
/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server/commands/vacuum.h:364:13: note: 'vacuum_delay_point' declared here
  364 | extern void vacuum_delay_point(bool is_analyze);
      |             ^                  ~~~~~~~~~~~~~~~
src/hnswvacuum.c:348:22: error: too few arguments to function call, single argument 'is_analyze' was not specified
  348 |                 vacuum_delay_point();
      |                 ~~~~~~~~~~~~~~~~~~ ^
/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server/commands/vacuum.h:364:13: note: 'vacuum_delay_point' declared here
  364 | extern void vacuum_delay_point(bool is_analyze);
      |             ^                  ~~~~~~~~~~~~~~~
src/hnswvacuum.c:460:22: error: too few arguments to function call, single argument 'is_analyze' was not specified
  460 |                 vacuum_delay_point();
      |                 ~~~~~~~~~~~~~~~~~~ ^
/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server/commands/vacuum.h:364:13: note: 'vacuum_delay_point' declared here
  364 | extern void vacuum_delay_point(bool is_analyze);
      |             ^                  ~~~~~~~~~~~~~~~
3 errors generated.
make: *** [<builtin>: src/hnswvacuum.o] Error 1</pre>

postgresql18Packages.pgvectorscale
<pre>@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/blmwvrd85j3pcnqs9ycb0vcrbm1kbajn-add-Cargo.lock.patch
patching file Cargo.lock
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pgvectorscale-0.7.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargo-pgrx buildPhase
error: unexpected argument '--pg18' found

  tip: a similar argument exists: '--pg17'

Usage: cargo pgrx init <--pg12 <PG12>|--pg13 <PG13>|--pg14 <PG14>|--pg15 <PG15>|--pg16 <PG16>|--pg17 <PG17>|--base-port <BASE_PORT>|--base-testing-port <BASE_TESTING_PORT>|--configure-flag <CONFIGURE_FLAG>|--valgrind|--jobs <JOBS>>

For more information, try '--help'.</pre>

postgresql18Packages.pgx_ulid
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pgx_ulid-0.2.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargo-pgrx buildPhase
error: unexpected argument '--pg18' found

  tip: a similar argument exists: '--pg17'

Usage: cargo pgrx init <--pg12 <PG12>|--pg13 <PG13>|--pg14 <PG14>|--pg15 <PG15>|--pg16 <PG16>|--pg17 <PG17>|--base-port <BASE_PORT>|--base-testing-port <BASE_TESTING_PORT>|--configure-flag <CONFIGURE_FLAG>|--valgrind|--jobs <JOBS>>

For more information, try '--help'.</pre>

postgresql18Packages.plv8
<pre>applying patch /nix/store/0bv74b8m0p45xp28bs4hzkdm0dwpcxd3-0001-build-Allow-using-V8-from-system.patch
patching file Makefile
Hunk #3 succeeded at 52 (offset 2 lines).
patching script interpreter paths in ./generate_upgrade.sh
./generate_upgrade.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash USE_SYSTEM_V8=1 SHLIB_LINK=-lv8 V8_OUTDIR=/nix/store/rp98xza0p2znvm3diydvwn6yxdixm4m6-nodejs-20.19.3-libv8/lib all
sed -e 's/^#undef PLV8_VERSION/#define PLV8_VERSION "3.2.3"/' plv8_config.h.in > plv8_config.h
clang++ -DJSONB_DIRECT_CONVERSION -Wall -std=c++17 -fno-rtti -O2 -fPIC -Wall -Wno-register -xc++ -I. -I./ -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/internal -I/nix/store/1bbi36a6x3dxkbg0lavcp7hkgp26kw5r-icu4c-76.1-dev/include  -I/nix/store/9k2l5pc8p2jfkhrr5jwvcqi3zs3hv12g-liburing-2.11-dev/include -D_GNU_SOURCE -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2 -I/nix/store/9i02h6l6ir617kpa5ybsv42g0jy94snr-lz4-1.10.0-dev/include -I/nix/store/j7srhraly1gf2zklj4wbdby02a1z7ckx-zstd-1.5.7-dev/include  -fPIC -c -o plv8.o plv8.cc
plv8.cc:2110:21: error: no member named 'attrs' in 'TupleDescData'
 2110 |                                                    m_tupdesc->attrs[c].atttypid,
      |                                                    ~~~~~~~~~  ^
plv8.cc:2211:18: error: no member named 'attrs' in 'TupleDescData'
 2211 |                 if (m_tupdesc->attrs[c].attisdropped)
      |                     ~~~~~~~~~  ^
2 errors generated.
make: *** [Makefile:102: plv8.o] Error 1</pre>

postgresql18Packages.postgis
<pre>clang -I./../liblwgeom -I../liblwgeom  -I/nix/store/v7ndf2l8h0jschyxmzf7n390gw5g6s60-geos-3.13.1/include -I/nix/store/80zsg55bmrbshmm0w2m2llf9h50bhf5g-proj-9.6.1-dev/include -I/nix/store/mdqrh2m073dirrsziq3a1j730hks5a2g-protobuf-c-1.5.2-dev/include -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2  -I/nix/store/ihafi3khxki1xihbbdjs3prl7dvfj35x-json-c-0.18-dev/include/json-c -I/nix/store/xx54vcvjf2084mi23dyg3km1cbfjnkzd-pcre2-10.44-dev/include -DNDEBUG  -std=gnu11 -g -O2 -fno-math-errno -fno-signed-zeros -Wall -O2 -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server -I/nix/store/80zsg55bmrbshmm0w2m2llf9h50bhf5g-proj-9.6.1-dev/include  -fPIC -DPIC  -c -o lwgeom_transform.o lwgeom_transform.c
clang -I./../liblwgeom -I../liblwgeom  -I/nix/store/v7ndf2l8h0jschyxmzf7n390gw5g6s60-geos-3.13.1/include -I/nix/store/80zsg55bmrbshmm0w2m2llf9h50bhf5g-proj-9.6.1-dev/include -I/nix/store/mdqrh2m073dirrsziq3a1j730hks5a2g-protobuf-c-1.5.2-dev/include -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2  -I/nix/store/ihafi3khxki1xihbbdjs3prl7dvfj35x-json-c-0.18-dev/include/json-c -I/nix/store/xx54vcvjf2084mi23dyg3km1cbfjnkzd-pcre2-10.44-dev/include -DNDEBUG  -std=gnu11 -g -O2 -fno-math-errno -fno-signed-zeros -Wall -O2 -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server -I/nix/store/80zsg55bmrbshmm0w2m2llf9h50bhf5g-proj-9.6.1-dev/include  -fPIC -DPIC  -c -o lwgeom_cache.o lwgeom_cache.c
clang -I./../liblwgeom -I../liblwgeom  -I/nix/store/v7ndf2l8h0jschyxmzf7n390gw5g6s60-geos-3.13.1/include -I/nix/store/80zsg55bmrbshmm0w2m2llf9h50bhf5g-proj-9.6.1-dev/include -I/nix/store/mdqrh2m073dirrsziq3a1j730hks5a2g-protobuf-c-1.5.2-dev/include -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2  -I/nix/store/ihafi3khxki1xihbbdjs3prl7dvfj35x-json-c-0.18-dev/include/json-c -I/nix/store/xx54vcvjf2084mi23dyg3km1cbfjnkzd-pcre2-10.44-dev/include -DNDEBUG  -std=gnu11 -g -O2 -fno-math-errno -fno-signed-zeros -Wall -O2 -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server -I/nix/store/80zsg55bmrbshmm0w2m2llf9h50bhf5g-proj-9.6.1-dev/include  -fPIC -DPIC  -c -o lwgeom_pg.o lwgeom_pg.c
clang -I./../liblwgeom -I../liblwgeom  -I/nix/store/v7ndf2l8h0jschyxmzf7n390gw5g6s60-geos-3.13.1/include -I/nix/store/80zsg55bmrbshmm0w2m2llf9h50bhf5g-proj-9.6.1-dev/include -I/nix/store/mdqrh2m073dirrsziq3a1j730hks5a2g-protobuf-c-1.5.2-dev/include -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2  -I/nix/store/ihafi3khxki1xihbbdjs3prl7dvfj35x-json-c-0.18-dev/include/json-c -I/nix/store/xx54vcvjf2084mi23dyg3km1cbfjnkzd-pcre2-10.44-dev/include -DNDEBUG  -std=gnu11 -g -O2 -fno-math-errno -fno-signed-zeros -Wall -O2 -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server -I/nix/store/80zsg55bmrbshmm0w2m2llf9h50bhf5g-proj-9.6.1-dev/include  -fPIC -DPIC  -c -o shared_gserialized.o shared_gserialized.c
ar rs libpgcommon.a gserialized_gist.o lwgeom_transform.o lwgeom_cache.o lwgeom_pg.o shared_gserialized.o
ar: warning: creating libpgcommon.a
make[1]: Leaving directory '/build/source/libpgcommon'
---- Making all in postgis
make[1]: Entering directory '/build/source/postgis'
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -fPIC -fvisibility=hidden -I../liblwgeom -I../liblwgeom -std=gnu11 -g -O2 -fno-math-errno -fno-signed-zeros -Wall -O2 -I../libpgcommon -I../deps/flatgeobuf -I../deps/wagyu -I../deps/uthash/include  -I/nix/store/v7ndf2l8h0jschyxmzf7n390gw5g6s60-geos-3.13.1/include -I/nix/store/80zsg55bmrbshmm0w2m2llf9h50bhf5g-proj-9.6.1-dev/include -I/nix/store/mdqrh2m073dirrsziq3a1j730hks5a2g-protobuf-c-1.5.2-dev/include -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2  -I/nix/store/ihafi3khxki1xihbbdjs3prl7dvfj35x-json-c-0.18-dev/include/json-c -I/nix/store/xx54vcvjf2084mi23dyg3km1cbfjnkzd-pcre2-10.44-dev/include -DNDEBUG   -fPIC -DPIC -I. -I./ -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server -I/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/internal -I/nix/store/1bbi36a6x3dxkbg0lavcp7hkgp26kw5r-icu4c-76.1-dev/include  -I/nix/store/9k2l5pc8p2jfkhrr5jwvcqi3zs3hv12g-liburing-2.11-dev/include -D_GNU_SOURCE -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2 -I/nix/store/9i02h6l6ir617kpa5ybsv42g0jy94snr-lz4-1.10.0-dev/include -I/nix/store/j7srhraly1gf2zklj4wbdby02a1z7ckx-zstd-1.5.7-dev/include   -c -o postgis_module.o postgis_module.c
postgis_module.c:83:18: error: assigning to 'pqsigfunc' (aka 'void (*)(int)') from incompatible type 'void'
   83 |   coreIntHandler = pqsignal(SIGINT, handleInterrupt);
      |                  ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
postgis_module.c:100:22: error: incompatible function pointer types assigning to 'ExecutorStart_hook_type' (aka 'bool (*)(struct QueryDesc *, int)') from 'void (QueryDesc *, int)' (aka 'void (struct QueryDesc *, int)') [-Wincompatible-function-pointer-types]
  100 |   ExecutorStart_hook = onExecutorStart;
      |                      ^ ~~~~~~~~~~~~~~~
2 errors generated.
make[1]: *** [<builtin>: postgis_module.o] Error 1
make[1]: Leaving directory '/build/source/postgis'
make: *** [GNUmakefile:36: all] Error 1</pre>

postgresql18Packages.rum
<pre>      |         ^
/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server/access/ginblock.h:172:9: note: previous definition is here
  172 | #define ItemPointerSetMax(p)  \
      |         ^
In file included from src/rumsort.c:28:
src/rum.h:165:9: warning: 'ItemPointerIsLossyPage' macro redefined [-Wmacro-redefined]
  165 | #define ItemPointerIsLossyPage(p)  \
      |         ^
/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server/access/ginblock.h:176:9: note: previous definition is here
  176 | #define ItemPointerIsLossyPage(p)  \
      |         ^
In file included from src/rumsort.c:28:
src/rum.h:191:3: error: typedef redefinition with different types ('struct PostingItem' vs 'struct PostingItem')
  191 | } PostingItem;
      |   ^
/nix/store/nv362ylr9k4yg0kk6gwcl91vsvly2a5s-postgresql-18beta1-dev/include/server/access/ginblock.h:188:3: note: previous definition is here
  188 | } PostingItem;
      |   ^
3 warnings and 1 error generated.
make: *** [<builtin>: src/rumsort.o] Error 1</pre>

postgresql18Packages.sqlite_fdw
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/42q8m04r8sps92jj2zsqy20cc8l3pg5j-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash USE_PGXS=1
Makefile:41: *** PostgreSQL 13, 14, 15, 16 or 17 is required to compile this extension.  Stop.</pre>

postgresql18Packages.tds_fdw
<pre>  129 |                                                                                         Cost startup_cost, Cost total_cost,
      |                                                                                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  130 |                                                                                         List *pathkeys,
      |                                                                                         ~~~~~~~~~~~~~~~
  131 |                                                                                         Relids required_outer,
      |                                                                                         ~~~~~~~~~~~~~~~~~~~~~~
  132 |                                                                                         Path *fdw_outerpath,
      |                                                                                         ~~~~~~~~~~~~~~~~~~~~
  133 |                                                                                         List *fdw_restrictinfo,
      |                                                                                         ~~~~~~~~~~~~~~~~~~~~~~~
  134 |                                                                                         List *fdw_private);
      |                                                                                         ~~~~~~~~~~~~~~~~~
src/tds_fdw.c:3953:8: warning: unused variable 'is_sql_server' [-Wunused-variable]
 3953 |         bool            is_sql_server = true;
      |                         ^~~~~~~~~~~~~
src/tds_fdw.c:3954:17: warning: unused variable 'buf' [-Wunused-variable]
 3954 |         StringInfoData buf;
      |                        ^~~
2 warnings and 7 errors generated.
make: *** [<builtin>: src/tds_fdw.o] Error 1</pre>

postgresql18Packages.timescaledb
<pre>-- Performing Test CC_SUPPORTS_NO_UNUSED_CLI_ARG - Success
-- Performing Test CC_SUPPORTS_NO_FORMAT_TRUNCATION
-- Performing Test CC_SUPPORTS_NO_FORMAT_TRUNCATION - Success
-- Performing Test CC_STRINGOP_TRUNCATION
-- Performing Test CC_STRINGOP_TRUNCATION - Failed
-- Compiler does not support -Wno-stringop-truncation
-- Performing Test CC_SUPPORTS_IMPLICIT_FALLTHROUGH
-- Performing Test CC_SUPPORTS_IMPLICIT_FALLTHROUGH - Success
-- Performing Test CC_SUPPORTS_NEWLINE_EOF
-- Performing Test CC_SUPPORTS_NEWLINE_EOF - Success
-- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN
-- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN - Success
-- Using compiler Clang
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- Compiling against PostgreSQL version 18.0 using pg_config '/nix/store/1pj8dd25z4isbs5rr0z35hj86vax3k48-pg_config/bin/pg_config'
CMake Error at CMakeLists.txt:388 (message):
  TimescaleDB only supports PostgreSQL 15, 16 and 17

-- Configuring incomplete, errors occurred!</pre>

postgresql18Packages.timescaledb_toolkit
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/timescaledb_toolkit-1.21.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargo-pgrx buildPhase
error: unexpected argument '--pg18' found

  tip: a similar argument exists: '--pg17'

Usage: cargo pgrx init <--pg12 <PG12>|--pg13 <PG13>|--pg14 <PG14>|--pg15 <PG15>|--pg16 <PG16>|--pg17 <PG17>|--base-port <BASE_PORT>|--base-testing-port <BASE_TESTING_PORT>|--configure-flag <CONFIGURE_FLAG>|--valgrind|--jobs <JOBS>>

For more information, try '--help'.</pre>
