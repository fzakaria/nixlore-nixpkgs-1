From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages.timescaledb: 2.14.2 -> 2.17.2; adopt, nixfmt; postgresqlPackages.timescaledb_toolkit: 1.18.0 -> 1.19.0
Date: Tue, 19 Nov 2024 20:41:51 +0000
Message-ID: <348223.c2486709350@nixpkgs.nixlore.dev>
In-Reply-To: <348223@nixpkgs.nixlore.dev>
References: <348223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348223#issuecomment-2486709350
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All good on darwin as well:

Result of `nixpkgs-review pr 348223` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- postgresql13JitPackages.timescaledb
- postgresql13JitPackages.timescaledb-apache
- postgresql13Packages.timescaledb
- postgresql13Packages.timescaledb-apache

  16 packages built:

- postgresql14JitPackages.timescaledb
- postgresql14JitPackages.timescaledb-apache
- postgresql14Packages.timescaledb
- postgresql14Packages.timescaledb-apache
- postgresql15JitPackages.timescaledb
- postgresql15JitPackages.timescaledb-apache
- postgresql15Packages.timescaledb
- postgresql15Packages.timescaledb-apache
- postgresql16JitPackages.timescaledb
- postgresql16JitPackages.timescaledb-apache
- postgresql16Packages.timescaledb
- postgresql16Packages.timescaledb-apache
- postgresql17JitPackages.timescaledb
- postgresql17JitPackages.timescaledb-apache
- postgresql17Packages.timescaledb
- postgresql17Packages.timescaledb-apache
