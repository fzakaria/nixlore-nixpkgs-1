From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] postgresqlPackages: housekeeping
Date: Mon, 17 Mar 2025 19:44:27 +0000
Message-ID: <390487.c2730656153@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487#issuecomment-2730656153
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 390487`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- postgresql13JitPackages.citus
- postgresql13Packages.citus
- postgresql14JitPackages.citus
- postgresql14Packages.citus

  :white_check_mark: 56 packages built:

- postgresql13JitPackages.apache_datasketches
- postgresql13JitPackages.pg-gvm
- postgresql13JitPackages.pg_squeeze
- postgresql13JitPackages.plr
- postgresql13JitPackages.wal2json
- postgresql13Packages.apache_datasketches
- postgresql13Packages.pg-gvm
- postgresql13Packages.pg_squeeze
- postgresql13Packages.plr
- postgresql13Packages.wal2json
- postgresql14JitPackages.apache_datasketches
- postgresql14JitPackages.pg-gvm
- postgresql14JitPackages.pg_squeeze
- postgresql14JitPackages.plr
- postgresql14JitPackages.wal2json
- postgresql14Packages.apache_datasketches
- postgresql14Packages.pg-gvm
- postgresql14Packages.pg_squeeze
- postgresql14Packages.plr
- postgresql14Packages.wal2json
- postgresql15JitPackages.apache_datasketches
- postgresql15JitPackages.citus
- postgresql15JitPackages.pg-gvm
- postgresql15JitPackages.pg_squeeze
- postgresql15JitPackages.plr
- postgresql15JitPackages.wal2json
- postgresql15Packages.apache_datasketches
- postgresql15Packages.citus
- postgresql15Packages.pg-gvm
- postgresql15Packages.pg_squeeze
- postgresql15Packages.plr
- postgresql15Packages.wal2json
- postgresql16JitPackages.apache_datasketches
- postgresql16JitPackages.citus
- postgresql16JitPackages.pg-gvm
- postgresql16JitPackages.pg_squeeze
- postgresql16JitPackages.plr
- postgresql16JitPackages.wal2json
- postgresql16Packages.apache_datasketches
- postgresql16Packages.citus
- postgresql16Packages.pg-gvm
- postgresql16Packages.pg_squeeze
- postgresql16Packages.plr
- postgresql16Packages.wal2json
- postgresqlJitPackages.apache_datasketches (postgresql17JitPackages.apache_datasketches)
- postgresqlJitPackages.citus (postgresql17JitPackages.citus)
- postgresqlJitPackages.pg-gvm (postgresql17JitPackages.pg-gvm)
- postgresqlJitPackages.pg_squeeze (postgresql17JitPackages.pg_squeeze)
- postgresqlJitPackages.plr (postgresql17JitPackages.plr)
- postgresqlJitPackages.wal2json (postgresql17JitPackages.wal2json)
- postgresqlPackages.apache_datasketches (postgresql17Packages.apache_datasketches)
- postgresqlPackages.citus (postgresql17Packages.citus)
- postgresqlPackages.pg-gvm (postgresql17Packages.pg-gvm)
- postgresqlPackages.pg_squeeze (postgresql17Packages.pg_squeeze)
- postgresqlPackages.plr (postgresql17Packages.plr)
- postgresqlPackages.wal2json (postgresql17Packages.wal2json)

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- postgresql13JitPackages.citus
- postgresql13Packages.citus
- postgresql14JitPackages.citus
- postgresql14Packages.citus

  :white_check_mark: 56 packages built:

- postgresql13JitPackages.apache_datasketches
- postgresql13JitPackages.pg-gvm
- postgresql13JitPackages.pg_squeeze
- postgresql13JitPackages.plr
- postgresql13JitPackages.wal2json
- postgresql13Packages.apache_datasketches
- postgresql13Packages.pg-gvm
- postgresql13Packages.pg_squeeze
- postgresql13Packages.plr
- postgresql13Packages.wal2json
- postgresql14JitPackages.apache_datasketches
- postgresql14JitPackages.pg-gvm
- postgresql14JitPackages.pg_squeeze
- postgresql14JitPackages.plr
- postgresql14JitPackages.wal2json
- postgresql14Packages.apache_datasketches
- postgresql14Packages.pg-gvm
- postgresql14Packages.pg_squeeze
- postgresql14Packages.plr
- postgresql14Packages.wal2json
- postgresql15JitPackages.apache_datasketches
- postgresql15JitPackages.citus
- postgresql15JitPackages.pg-gvm
- postgresql15JitPackages.pg_squeeze
- postgresql15JitPackages.plr
- postgresql15JitPackages.wal2json
- postgresql15Packages.apache_datasketches
- postgresql15Packages.citus
- postgresql15Packages.pg-gvm
- postgresql15Packages.pg_squeeze
- postgresql15Packages.plr
- postgresql15Packages.wal2json
- postgresql16JitPackages.apache_datasketches
- postgresql16JitPackages.citus
- postgresql16JitPackages.pg-gvm
- postgresql16JitPackages.pg_squeeze
- postgresql16JitPackages.plr
- postgresql16JitPackages.wal2json
- postgresql16Packages.apache_datasketches
- postgresql16Packages.citus
- postgresql16Packages.pg-gvm
- postgresql16Packages.pg_squeeze
- postgresql16Packages.plr
- postgresql16Packages.wal2json
- postgresqlJitPackages.apache_datasketches (postgresql17JitPackages.apache_datasketches)
- postgresqlJitPackages.citus (postgresql17JitPackages.citus)
- postgresqlJitPackages.pg-gvm (postgresql17JitPackages.pg-gvm)
- postgresqlJitPackages.pg_squeeze (postgresql17JitPackages.pg_squeeze)
- postgresqlJitPackages.plr (postgresql17JitPackages.plr)
- postgresqlJitPackages.wal2json (postgresql17JitPackages.wal2json)
- postgresqlPackages.apache_datasketches (postgresql17Packages.apache_datasketches)
- postgresqlPackages.citus (postgresql17Packages.citus)
- postgresqlPackages.pg-gvm (postgresql17Packages.pg-gvm)
- postgresqlPackages.pg_squeeze (postgresql17Packages.pg_squeeze)
- postgresqlPackages.plr (postgresql17Packages.plr)
- postgresqlPackages.wal2json (postgresql17Packages.wal2json)

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- postgresql13JitPackages.citus
- postgresql13Packages.citus
- postgresql14JitPackages.citus
- postgresql14Packages.citus

  :white_check_mark: 46 packages built:

- postgresql13JitPackages.apache_datasketches
- postgresql13JitPackages.pg_squeeze
- postgresql13JitPackages.plr
- postgresql13JitPackages.wal2json
- postgresql13Packages.apache_datasketches
- postgresql13Packages.pg_squeeze
- postgresql13Packages.plr
- postgresql13Packages.wal2json
- postgresql14JitPackages.apache_datasketches
- postgresql14JitPackages.pg_squeeze
- postgresql14JitPackages.plr
- postgresql14JitPackages.wal2json
- postgresql14Packages.apache_datasketches
- postgresql14Packages.pg_squeeze
- postgresql14Packages.plr
- postgresql14Packages.wal2json
- postgresql15JitPackages.apache_datasketches
- postgresql15JitPackages.citus
- postgresql15JitPackages.pg_squeeze
- postgresql15JitPackages.plr
- postgresql15JitPackages.wal2json
- postgresql15Packages.apache_datasketches
- postgresql15Packages.citus
- postgresql15Packages.pg_squeeze
- postgresql15Packages.plr
- postgresql15Packages.wal2json
- postgresql16JitPackages.apache_datasketches
- postgresql16JitPackages.citus
- postgresql16JitPackages.pg_squeeze
- postgresql16JitPackages.plr
- postgresql16JitPackages.wal2json
- postgresql16Packages.apache_datasketches
- postgresql16Packages.citus
- postgresql16Packages.pg_squeeze
- postgresql16Packages.plr
- postgresql16Packages.wal2json
- postgresqlJitPackages.apache_datasketches (postgresql17JitPackages.apache_datasketches)
- postgresqlJitPackages.citus (postgresql17JitPackages.citus)
- postgresqlJitPackages.pg_squeeze (postgresql17JitPackages.pg_squeeze)
- postgresqlJitPackages.plr (postgresql17JitPackages.plr)
- postgresqlJitPackages.wal2json (postgresql17JitPackages.wal2json)
- postgresqlPackages.apache_datasketches (postgresql17Packages.apache_datasketches)
- postgresqlPackages.citus (postgresql17Packages.citus)
- postgresqlPackages.pg_squeeze (postgresql17Packages.pg_squeeze)
- postgresqlPackages.plr (postgresql17Packages.plr)
- postgresqlPackages.wal2json (postgresql17Packages.wal2json)

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- postgresql13JitPackages.citus
- postgresql13Packages.citus
- postgresql14JitPackages.citus
- postgresql14Packages.citus

  :x: 10 packages failed to build:

- postgresql15JitPackages.apache_datasketches
- postgresql15JitPackages.citus
- postgresql15JitPackages.pg_squeeze
- postgresql15JitPackages.plr
- postgresql15JitPackages.wal2json
- postgresql16Packages.apache_datasketches
- postgresql16Packages.citus
- postgresql16Packages.pg_squeeze
- postgresql16Packages.plr
- postgresql16Packages.wal2json

  :white_check_mark: 36 packages built:

- postgresql13JitPackages.apache_datasketches
- postgresql13JitPackages.pg_squeeze
- postgresql13JitPackages.plr
- postgresql13JitPackages.wal2json
- postgresql13Packages.apache_datasketches
- postgresql13Packages.pg_squeeze
- postgresql13Packages.plr
- postgresql13Packages.wal2json
- postgresql14JitPackages.apache_datasketches
- postgresql14JitPackages.pg_squeeze
- postgresql14JitPackages.plr
- postgresql14JitPackages.wal2json
- postgresql14Packages.apache_datasketches
- postgresql14Packages.pg_squeeze
- postgresql14Packages.plr
- postgresql14Packages.wal2json
- postgresql15Packages.apache_datasketches
- postgresql15Packages.citus
- postgresql15Packages.pg_squeeze
- postgresql15Packages.plr
- postgresql15Packages.wal2json
- postgresql16JitPackages.apache_datasketches
- postgresql16JitPackages.citus
- postgresql16JitPackages.pg_squeeze
- postgresql16JitPackages.plr
- postgresql16JitPackages.wal2json
- postgresqlJitPackages.apache_datasketches (postgresql17JitPackages.apache_datasketches)
- postgresqlJitPackages.citus (postgresql17JitPackages.citus)
- postgresqlJitPackages.pg_squeeze (postgresql17JitPackages.pg_squeeze)
- postgresqlJitPackages.plr (postgresql17JitPackages.plr)
- postgresqlJitPackages.wal2json (postgresql17JitPackages.wal2json)
- postgresqlPackages.apache_datasketches (postgresql17Packages.apache_datasketches)
- postgresqlPackages.citus (postgresql17Packages.citus)
- postgresqlPackages.pg_squeeze (postgresql17Packages.pg_squeeze)
- postgresqlPackages.plr (postgresql17Packages.plr)
- postgresqlPackages.wal2json (postgresql17Packages.wal2json)

---

The aarch64-darwin failures are because postgresql_15 and postgresql_16 fail to build there right now with this:
```
error: build of '/nix/store/3czq1a67pbpkkmh969b6mwjbl6fzal7z-postgresql-16.8.drv' on 'ssh-ng://wolfgangwalther@darwin-build-box.nix-community.org' failed: derivation contains an illegal reference specifier 'man'
error: build of '/nix/store/swkwajhlx2cvydv3fxpmb9pn287wadc5-postgresql-jit-15.12.drv' on 'ssh-ng://wolfgangwalther@darwin-build-box.nix-community.org' failed: derivation contains an illegal reference specifier 'doc'
```
IIRC, that's the nix-bug we hit a while ago. @Ma27 were you able to fix that, btw?
