From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages.timescaledb: 2.14.2 -> 2.17.2; adopt, nixfmt; postgresqlPackages.timescaledb_toolkit: 1.18.0 -> 1.19.0
Date: Wed, 20 Nov 2024 20:57:47 +0000
Message-ID: <348223.r2449684387@nixpkgs.nixlore.dev>
In-Reply-To: <348223@nixpkgs.nixlore.dev>
References: <348223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348223#pullrequestreview-2449684387
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 348223` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- postgresql13JitPackages.timescaledb
- postgresql13JitPackages.timescaledb-apache
- postgresql13Packages.timescaledb
- postgresql13Packages.timescaledb-apache

  1 package blacklisted:

- nixos-install-tools

  27 packages built:

- cargo-pgrx_0_12_6
- postgresql13JitPackages.timescaledb_toolkit
- postgresql13Packages.timescaledb_toolkit
- postgresql14JitPackages.timescaledb
- postgresql14JitPackages.timescaledb-apache
- postgresql14JitPackages.timescaledb_toolkit
- postgresql14Packages.timescaledb
- postgresql14Packages.timescaledb-apache
- postgresql14Packages.timescaledb_toolkit
- postgresql15JitPackages.timescaledb
- postgresql15JitPackages.timescaledb-apache
- postgresql15JitPackages.timescaledb_toolkit
- postgresql15Packages.timescaledb
- postgresql15Packages.timescaledb-apache
- postgresql15Packages.timescaledb_toolkit
- postgresql16JitPackages.timescaledb
- postgresql16JitPackages.timescaledb-apache
- postgresql16JitPackages.timescaledb_toolkit
- postgresql16Packages.timescaledb
- postgresql16Packages.timescaledb-apache
- postgresql16Packages.timescaledb_toolkit
- postgresql17JitPackages.timescaledb
- postgresql17JitPackages.timescaledb-apache
- postgresql17JitPackages.timescaledb_toolkit
- postgresql17Packages.timescaledb
- postgresql17Packages.timescaledb-apache
- postgresql17Packages.timescaledb_toolkit

---

`nixosTests.postgresql.timescaledb` also built fine for all versions.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
