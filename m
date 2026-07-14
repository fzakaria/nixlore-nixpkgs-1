From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logica: init at 1.3.14159265358
Date: Tue, 14 Jul 2026 21:21:48 +0000
Message-ID: <378389.c4974112593@nixpkgs.nixlore.dev>
In-Reply-To: <378389@nixpkgs.nixlore.dev>
References: <378389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378389#issuecomment-4974112593
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 378389`
Commit: `f8bee1636d70ae07855f75cd119b6fed395a9785`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- python313Packages.logica

  :white_check_mark: 1 package built:

- logica (python314Packages.logica)

---

python313Packages.logica
<pre>                 sqlite_functor_over_constant_test   RUNNING
                 sqlite_functor_over_constant_test   PASSED
                      duckdb_smoothed_winmove_test   RUNNING
                      duckdb_smoothed_winmove_test   PASSED
                     duckdb_iteration_closure_test   RUNNING
                     duckdb_iteration_closure_test   PASSED
                           duckdb_diamond_abc_test   RUNNING
                           duckdb_diamond_abc_test   PASSED
                    duckdb_diamond_stop_order_test   RUNNING
                    duckdb_diamond_stop_order_test   PASSED
                      duckdb_diamond_fixpoint_test   RUNNING
                      duckdb_diamond_fixpoint_test   PASSED
                   duckdb_diamond_fixpoint_tc_test   RUNNING
                   duckdb_diamond_fixpoint_tc_test   PASSED
                                  duckdb_stop_test   RUNNING
                                  duckdb_stop_test   PASSED
                              sqlite_subquery_test   RUNNING
                              sqlite_subquery_test   PASSED
                                       sqlite_test   RUNNING
                                       sqlite_test   PASSED</pre>
