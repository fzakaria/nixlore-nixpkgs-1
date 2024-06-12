From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] duckdb: add maintainer; fix: cross, cmake install dirs; remove update script
Date: Wed, 12 Jun 2024 03:08:42 +0000
Message-ID: <319030.c2162018476@nixpkgs.nixlore.dev>
In-Reply-To: <319030@nixpkgs.nixlore.dev>
References: <319030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319030#issuecomment-2162018476
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben can you share the build errors? it seems like duckdb is failing for you on linux but the build failure is not reproducible on the ofborg builds nor my 2 local machines. i assume the freebsd cross failure you reported is due to the same reason your linux builds are failing.

Result of `nixpkgs-review pr 319030` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages built:

- duckdb
- duckdb.dev
- duckdb.lib
- mycli
- mycli.dist
- open-webui
- open-webui.dist
- python311Packages.duckdb
- python311Packages.duckdb-engine
- python311Packages.duckdb-engine.dist
- python311Packages.duckdb.dist
- python311Packages.ibis-framework
- python311Packages.ibis-framework.dist
- python311Packages.langchain-community
- python311Packages.langchain-community.dist
- python311Packages.sqlglot
- python311Packages.sqlglot.dist
- python312Packages.duckdb
- python312Packages.duckdb.dist
- python312Packages.sqlglot
- python312Packages.sqlglot.dist
- sbclPackages.duckdb
- vimPlugins.nvim-dbee
