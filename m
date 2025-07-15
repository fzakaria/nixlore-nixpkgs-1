From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetds: 1.5.3 -> 1.5.4
Date: Tue, 15 Jul 2025 15:02:07 +0000
Message-ID: <425423.c3073987064@nixpkgs.nixlore.dev>
In-Reply-To: <425423@nixpkgs.nixlore.dev>
References: <425423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425423#issuecomment-3073987064
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425423`
Commit: `0356a41987df4d8e85d8f260e30f78915bf7b1e5`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- postgresql18Packages.tds_fdw

  :white_check_mark: 29 packages built:

- freetds
- nagiosPlugins.check_mssql_health
- perl538Packages.DBDsybase
- perl538Packages.DBDsybase.devdoc
- perl540Packages.DBDsybase
- perl540Packages.DBDsybase.devdoc
- pgloader
- php81Extensions.pdo_dblib
- php81Extensions.pdo_dblib.dev
- php82Extensions.pdo_dblib
- php82Extensions.pdo_dblib.dev
- php83Extensions.pdo_dblib
- php83Extensions.pdo_dblib.dev
- php84Extensions.pdo_dblib
- php84Extensions.pdo_dblib.dev
- postgresql13Packages.tds_fdw
- postgresql14Packages.tds_fdw
- postgresql15Packages.tds_fdw
- postgresql16Packages.tds_fdw
- postgresql17Packages.tds_fdw
- python312Packages.pymssql
- python312Packages.pymssql.dist
- python313Packages.pymssql
- python313Packages.pymssql.dist
- rubyPackages.tiny_tds
- rubyPackages_3_1.tiny_tds
- rubyPackages_3_2.tiny_tds
- rubyPackages_3_4.tiny_tds
- sqsh

---
### `aarch64-linux`

  :x: 1 package failed to build:

- postgresql18Packages.tds_fdw

  :white_check_mark: 29 packages built:

- freetds
- nagiosPlugins.check_mssql_health
- perl538Packages.DBDsybase
- perl538Packages.DBDsybase.devdoc
- perl540Packages.DBDsybase
- perl540Packages.DBDsybase.devdoc
- pgloader
- php81Extensions.pdo_dblib
- php81Extensions.pdo_dblib.dev
- php82Extensions.pdo_dblib
- php82Extensions.pdo_dblib.dev
- php83Extensions.pdo_dblib
- php83Extensions.pdo_dblib.dev
- php84Extensions.pdo_dblib
- php84Extensions.pdo_dblib.dev
- postgresql13Packages.tds_fdw
- postgresql14Packages.tds_fdw
- postgresql15Packages.tds_fdw
- postgresql16Packages.tds_fdw
- postgresql17Packages.tds_fdw
- python312Packages.pymssql
- python312Packages.pymssql.dist
- python313Packages.pymssql
- python313Packages.pymssql.dist
- rubyPackages.tiny_tds
- rubyPackages_3_1.tiny_tds
- rubyPackages_3_2.tiny_tds
- rubyPackages_3_4.tiny_tds
- sqsh

---

Error logs: `x86_64-linux`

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

---

Error logs: `aarch64-linux`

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
