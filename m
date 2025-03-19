From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlJitPackages.timescaledb: fix build
Date: Wed, 19 Mar 2025 21:29:39 +0000
Message-ID: <391374.c2738165497@nixpkgs.nixlore.dev>
In-Reply-To: <391374@nixpkgs.nixlore.dev>
References: <391374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391374#issuecomment-2738165497
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 391374`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- postgresql13JitPackages.timescaledb
- postgresql13JitPackages.timescaledb-apache
- postgresql13Packages.timescaledb
- postgresql13Packages.timescaledb-apache

  :white_check_mark: 16 packages built:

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
- postgresqlJitPackages.timescaledb (postgresql17JitPackages.timescaledb)
- postgresqlJitPackages.timescaledb-apache (postgresql17JitPackages.timescaledb-apache)
- postgresqlPackages.timescaledb (postgresql17Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql17Packages.timescaledb-apache)

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- postgresql13JitPackages.timescaledb
- postgresql13JitPackages.timescaledb-apache
- postgresql13Packages.timescaledb
- postgresql13Packages.timescaledb-apache

  :white_check_mark: 16 packages built:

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
- postgresqlJitPackages.timescaledb (postgresql17JitPackages.timescaledb)
- postgresqlJitPackages.timescaledb-apache (postgresql17JitPackages.timescaledb-apache)
- postgresqlPackages.timescaledb (postgresql17Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql17Packages.timescaledb-apache)

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- postgresql13JitPackages.timescaledb
- postgresql13JitPackages.timescaledb-apache
- postgresql13Packages.timescaledb
- postgresql13Packages.timescaledb-apache

  :white_check_mark: 16 packages built:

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
- postgresqlJitPackages.timescaledb (postgresql17JitPackages.timescaledb)
- postgresqlJitPackages.timescaledb-apache (postgresql17JitPackages.timescaledb-apache)
- postgresqlPackages.timescaledb (postgresql17Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql17Packages.timescaledb-apache)

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- postgresql13JitPackages.timescaledb
- postgresql13JitPackages.timescaledb-apache
- postgresql13Packages.timescaledb
- postgresql13Packages.timescaledb-apache

  :x: 4 packages failed to build:

- postgresql15JitPackages.timescaledb
- postgresql15JitPackages.timescaledb-apache
- postgresql16Packages.timescaledb
- postgresql16Packages.timescaledb-apache

  :white_check_mark: 12 packages built:

- postgresql14JitPackages.timescaledb
- postgresql14JitPackages.timescaledb-apache
- postgresql14Packages.timescaledb
- postgresql14Packages.timescaledb-apache
- postgresql15Packages.timescaledb
- postgresql15Packages.timescaledb-apache
- postgresql16JitPackages.timescaledb
- postgresql16JitPackages.timescaledb-apache
- postgresqlJitPackages.timescaledb (postgresql17JitPackages.timescaledb)
- postgresqlJitPackages.timescaledb-apache (postgresql17JitPackages.timescaledb-apache)
- postgresqlPackages.timescaledb (postgresql17Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql17Packages.timescaledb-apache)

---

aarch64-darwin failures unrelated to this PR.
