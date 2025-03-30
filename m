From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgvectorscale: init at 0.7.0, buildPgrxExtension: support cargo workspaces
Date: Sun, 30 Mar 2025 14:16:13 +0000
Message-ID: <393689.c2764583305@nixpkgs.nixlore.dev>
In-Reply-To: <393689@nixpkgs.nixlore.dev>
References: <393689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393689#issuecomment-2764583305
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 393689`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- postgresql13JitPackages.pgvecto-rs
- postgresql13JitPackages.pgx_ulid
- postgresql13Packages.pgvecto-rs
- postgresql13Packages.pgx_ulid
- postgresql17JitPackages.pgvecto-rs
- postgresql17Packages.pgvecto-rs
- postgresqlJitPackages.pgvecto-rs
- postgresqlPackages.pgvecto-rs

  :white_check_mark: 34 packages built:

- postgresql13JitPackages.pgvectorscale
- postgresql13JitPackages.timescaledb_toolkit
- postgresql13Packages.pgvectorscale
- postgresql13Packages.timescaledb_toolkit
- postgresql14JitPackages.pgvecto-rs
- postgresql14JitPackages.pgvectorscale
- postgresql14JitPackages.pgx_ulid
- postgresql14JitPackages.timescaledb_toolkit
- postgresql14Packages.pgvecto-rs
- postgresql14Packages.pgvectorscale
- postgresql14Packages.pgx_ulid
- postgresql14Packages.timescaledb_toolkit
- postgresql15JitPackages.pgvecto-rs
- postgresql15JitPackages.pgvectorscale
- postgresql15JitPackages.pgx_ulid
- postgresql15JitPackages.timescaledb_toolkit
- postgresql15Packages.pgvecto-rs
- postgresql15Packages.pgvectorscale
- postgresql15Packages.pgx_ulid
- postgresql15Packages.timescaledb_toolkit
- postgresql16JitPackages.pgvecto-rs
- postgresql16JitPackages.pgvectorscale
- postgresql16JitPackages.pgx_ulid
- postgresql16JitPackages.timescaledb_toolkit
- postgresql16Packages.pgvecto-rs
- postgresql16Packages.pgvectorscale
- postgresql16Packages.pgx_ulid
- postgresql16Packages.timescaledb_toolkit
- postgresqlJitPackages.pgvectorscale (postgresql17JitPackages.pgvectorscale)
- postgresqlJitPackages.pgx_ulid (postgresql17JitPackages.pgx_ulid)
- postgresqlJitPackages.timescaledb_toolkit (postgresql17JitPackages.timescaledb_toolkit)
- postgresqlPackages.pgvectorscale (postgresql17Packages.pgvectorscale)
- postgresqlPackages.pgx_ulid (postgresql17Packages.pgx_ulid)
- postgresqlPackages.timescaledb_toolkit (postgresql17Packages.timescaledb_toolkit)

---
### `aarch64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- postgresql13JitPackages.pgvecto-rs
- postgresql13JitPackages.pgx_ulid
- postgresql13Packages.pgvecto-rs
- postgresql13Packages.pgx_ulid
- postgresql17JitPackages.pgvecto-rs
- postgresql17Packages.pgvecto-rs
- postgresqlJitPackages.pgvecto-rs
- postgresqlPackages.pgvecto-rs

  :white_check_mark: 34 packages built:

- postgresql13JitPackages.pgvectorscale
- postgresql13JitPackages.timescaledb_toolkit
- postgresql13Packages.pgvectorscale
- postgresql13Packages.timescaledb_toolkit
- postgresql14JitPackages.pgvecto-rs
- postgresql14JitPackages.pgvectorscale
- postgresql14JitPackages.pgx_ulid
- postgresql14JitPackages.timescaledb_toolkit
- postgresql14Packages.pgvecto-rs
- postgresql14Packages.pgvectorscale
- postgresql14Packages.pgx_ulid
- postgresql14Packages.timescaledb_toolkit
- postgresql15JitPackages.pgvecto-rs
- postgresql15JitPackages.pgvectorscale
- postgresql15JitPackages.pgx_ulid
- postgresql15JitPackages.timescaledb_toolkit
- postgresql15Packages.pgvecto-rs
- postgresql15Packages.pgvectorscale
- postgresql15Packages.pgx_ulid
- postgresql15Packages.timescaledb_toolkit
- postgresql16JitPackages.pgvecto-rs
- postgresql16JitPackages.pgvectorscale
- postgresql16JitPackages.pgx_ulid
- postgresql16JitPackages.timescaledb_toolkit
- postgresql16Packages.pgvecto-rs
- postgresql16Packages.pgvectorscale
- postgresql16Packages.pgx_ulid
- postgresql16Packages.timescaledb_toolkit
- postgresqlJitPackages.pgvectorscale (postgresql17JitPackages.pgvectorscale)
- postgresqlJitPackages.pgx_ulid (postgresql17JitPackages.pgx_ulid)
- postgresqlJitPackages.timescaledb_toolkit (postgresql17JitPackages.timescaledb_toolkit)
- postgresqlPackages.pgvectorscale (postgresql17Packages.pgvectorscale)
- postgresqlPackages.pgx_ulid (postgresql17Packages.pgx_ulid)
- postgresqlPackages.timescaledb_toolkit (postgresql17Packages.timescaledb_toolkit)

---
### `x86_64-darwin`

  :fast_forward: 48 packages marked as broken and skipped:

- postgresql13JitPackages.pgvecto-rs
- postgresql13JitPackages.pgvectorscale
- postgresql13JitPackages.pgx_ulid
- postgresql13JitPackages.timescaledb_toolkit
- postgresql13Packages.pgvecto-rs
- postgresql13Packages.pgvectorscale
- postgresql13Packages.pgx_ulid
- postgresql13Packages.timescaledb_toolkit
- postgresql14JitPackages.pgvecto-rs
- postgresql14JitPackages.pgvectorscale
- postgresql14JitPackages.pgx_ulid
- postgresql14JitPackages.timescaledb_toolkit
- postgresql14Packages.pgvecto-rs
- postgresql14Packages.pgvectorscale
- postgresql14Packages.pgx_ulid
- postgresql14Packages.timescaledb_toolkit
- postgresql15JitPackages.pgvecto-rs
- postgresql15JitPackages.pgvectorscale
- postgresql15JitPackages.pgx_ulid
- postgresql15JitPackages.timescaledb_toolkit
- postgresql15Packages.pgvecto-rs
- postgresql15Packages.pgvectorscale
- postgresql15Packages.pgx_ulid
- postgresql15Packages.timescaledb_toolkit
- postgresql16JitPackages.pgvecto-rs
- postgresql16JitPackages.pgvectorscale
- postgresql16JitPackages.pgx_ulid
- postgresql16JitPackages.timescaledb_toolkit
- postgresql16Packages.pgvecto-rs
- postgresql16Packages.pgvectorscale
- postgresql16Packages.pgx_ulid
- postgresql16Packages.timescaledb_toolkit
- postgresql17JitPackages.pgvecto-rs
- postgresql17JitPackages.pgvectorscale
- postgresql17JitPackages.pgx_ulid
- postgresql17JitPackages.timescaledb_toolkit
- postgresql17Packages.pgvecto-rs
- postgresql17Packages.pgvectorscale
- postgresql17Packages.pgx_ulid
- postgresql17Packages.timescaledb_toolkit
- postgresqlJitPackages.pgvecto-rs
- postgresqlJitPackages.pgvectorscale
- postgresqlJitPackages.pgx_ulid
- postgresqlJitPackages.timescaledb_toolkit
- postgresqlPackages.pgvecto-rs
- postgresqlPackages.pgvectorscale
- postgresqlPackages.pgx_ulid
- postgresqlPackages.timescaledb_toolkit

---
### `aarch64-darwin`

  :fast_forward: 48 packages marked as broken and skipped:

- postgresql13JitPackages.pgvecto-rs
- postgresql13JitPackages.pgvectorscale
- postgresql13JitPackages.pgx_ulid
- postgresql13JitPackages.timescaledb_toolkit
- postgresql13Packages.pgvecto-rs
- postgresql13Packages.pgvectorscale
- postgresql13Packages.pgx_ulid
- postgresql13Packages.timescaledb_toolkit
- postgresql14JitPackages.pgvecto-rs
- postgresql14JitPackages.pgvectorscale
- postgresql14JitPackages.pgx_ulid
- postgresql14JitPackages.timescaledb_toolkit
- postgresql14Packages.pgvecto-rs
- postgresql14Packages.pgvectorscale
- postgresql14Packages.pgx_ulid
- postgresql14Packages.timescaledb_toolkit
- postgresql15JitPackages.pgvecto-rs
- postgresql15JitPackages.pgvectorscale
- postgresql15JitPackages.pgx_ulid
- postgresql15JitPackages.timescaledb_toolkit
- postgresql15Packages.pgvecto-rs
- postgresql15Packages.pgvectorscale
- postgresql15Packages.pgx_ulid
- postgresql15Packages.timescaledb_toolkit
- postgresql16JitPackages.pgvecto-rs
- postgresql16JitPackages.pgvectorscale
- postgresql16JitPackages.pgx_ulid
- postgresql16JitPackages.timescaledb_toolkit
- postgresql16Packages.pgvecto-rs
- postgresql16Packages.pgvectorscale
- postgresql16Packages.pgx_ulid
- postgresql16Packages.timescaledb_toolkit
- postgresql17JitPackages.pgvecto-rs
- postgresql17JitPackages.pgvectorscale
- postgresql17JitPackages.pgx_ulid
- postgresql17JitPackages.timescaledb_toolkit
- postgresql17Packages.pgvecto-rs
- postgresql17Packages.pgvectorscale
- postgresql17Packages.pgx_ulid
- postgresql17Packages.timescaledb_toolkit
- postgresqlJitPackages.pgvecto-rs
- postgresqlJitPackages.pgvectorscale
- postgresqlJitPackages.pgx_ulid
- postgresqlJitPackages.timescaledb_toolkit
- postgresqlPackages.pgvecto-rs
- postgresqlPackages.pgvectorscale
- postgresqlPackages.pgx_ulid
- postgresqlPackages.timescaledb_toolkit
