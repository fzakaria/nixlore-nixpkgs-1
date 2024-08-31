From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] duckdb: add patch for CVE-2024-41672
Date: Sat, 31 Aug 2024 21:35:08 +0000
Message-ID: <337510.r2274141177@nixpkgs.nixlore.dev>
In-Reply-To: <337510@nixpkgs.nixlore.dev>
References: <337510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337510#pullrequestreview-2274141177
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream patch is small, nixpkgs-review happy on Linux x86_64 and aarch64.

Result of `nixpkgs-review pr 337510` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages built:

- duckdb
- duckdb.dev
- duckdb.lib
- mycli
- mycli.dist
- python311Packages.duckdb
- python311Packages.duckdb-engine
- python311Packages.duckdb-engine.dist
- python311Packages.duckdb.dist
- python311Packages.ibis-framework
- python311Packages.ibis-framework.dist
- python311Packages.sqlglot
- python311Packages.sqlglot.dist
- python312Packages.duckdb
- python312Packages.duckdb.dist
- python312Packages.sqlglot
- python312Packages.sqlglot.dist
- sbclPackages.duckdb
- vimPlugins.nvim-dbee

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
