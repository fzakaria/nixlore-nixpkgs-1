From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] duckdb, python311Packages.duckdb: 0.10.1 -> 0.10.2
Date: Mon, 22 Apr 2024 01:09:25 +0000
Message-ID: <305795.c2068309582@nixpkgs.nixlore.dev>
In-Reply-To: <305795@nixpkgs.nixlore.dev>
References: <305795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305795#issuecomment-2068309582
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ibis-framework is broken on master: https://hydra.nixos.org/build/257125007

Result of `nixpkgs-review pr 305795` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python311Packages.ibis-framework
- python311Packages.ibis-framework.dist

  16 packages built:

- duckdb
- duckdb.dev
- duckdb.lib
- mycli
- mycli.dist
- python311Packages.duckdb
- python311Packages.duckdb-engine
- python311Packages.duckdb-engine.dist
- python311Packages.duckdb.dist
- python311Packages.sqlglot
- python311Packages.sqlglot.dist
- python312Packages.duckdb
- python312Packages.duckdb.dist
- python312Packages.sqlglot
- python312Packages.sqlglot.dist
- sbclPackages.duckdb
