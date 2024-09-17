From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] duckdb: 1.0.0 -> 1.1.1
Date: Tue, 17 Sep 2024 12:57:27 +0000
Message-ID: <341169.c2355695033@nixpkgs.nixlore.dev>
In-Reply-To: <341169@nixpkgs.nixlore.dev>
References: <341169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341169#issuecomment-2355695033
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 341169` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages failed to build:

- python311Packages.duckdb-engine
- python311Packages.duckdb-engine.dist
- python311Packages.graphrag
- python311Packages.graphrag.dist
- python311Packages.jupysql
- python311Packages.jupysql.dist
- python311Packages.lancedb
- python311Packages.lancedb.dist
- python311Packages.pylance
- python311Packages.pylance.dist
- python312Packages.duckdb-engine
- python312Packages.duckdb-engine.dist
- python312Packages.graphrag
- python312Packages.graphrag.dist
- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.pylance
- python312Packages.pylance.dist

  25 packages built:

- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- duckdb
- duckdb.dev
- duckdb.lib
- mycli
- mycli.dist
- python311Packages.datafusion
- python311Packages.datafusion.dist
- python311Packages.duckdb
- python311Packages.duckdb.dist
- python311Packages.ibis-framework
- python311Packages.ibis-framework.dist
- python311Packages.sqlglot
- python311Packages.sqlglot.dist
- python312Packages.datafusion
- python312Packages.datafusion.dist
- python312Packages.duckdb
- python312Packages.duckdb.dist
- python312Packages.ibis-framework
- python312Packages.ibis-framework.dist
- python312Packages.sqlglot
- python312Packages.sqlglot.dist
- sbclPackages.duckdb
- vimPlugins.nvim-dbee
