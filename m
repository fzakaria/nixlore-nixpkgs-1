From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_partman: 5.2.2 -> 5.2.4
Date: Sun, 05 Jan 2025 18:49:39 +0000
Message-ID: <371048.c2571717799@nixpkgs.nixlore.dev>
In-Reply-To: <371048@nixpkgs.nixlore.dev>
References: <371048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371048#issuecomment-2571717799
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371048`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- postgresql13JitPackages.pg_partman
- postgresql13Packages.pg_partman

  :white_check_mark: 8 packages built:

- postgresql14JitPackages.pg_partman
- postgresql14Packages.pg_partman
- postgresql15JitPackages.pg_partman
- postgresql15Packages.pg_partman
- postgresql16JitPackages.pg_partman
- postgresql16Packages.pg_partman
- postgresqlJitPackages.pg_partman (postgresql17JitPackages.pg_partman)
- postgresqlPackages.pg_partman (postgresql17Packages.pg_partman)

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- postgresql13JitPackages.pg_partman
- postgresql13Packages.pg_partman

  :x: 5 packages failed to build:

- postgresql15JitPackages.pg_partman
- postgresql15Packages.pg_partman
- postgresql16JitPackages.pg_partman
- postgresql16Packages.pg_partman
- postgresqlJitPackages.pg_partman (postgresql17JitPackages.pg_partman)

  :white_check_mark: 3 packages built:

- postgresql14JitPackages.pg_partman
- postgresql14Packages.pg_partman
- postgresqlPackages.pg_partman (postgresql17Packages.pg_partman)

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- postgresql13JitPackages.pg_partman
- postgresql13Packages.pg_partman

  :white_check_mark: 8 packages built:

- postgresql14JitPackages.pg_partman
- postgresql14Packages.pg_partman
- postgresql15JitPackages.pg_partman
- postgresql15Packages.pg_partman
- postgresql16JitPackages.pg_partman
- postgresql16Packages.pg_partman
- postgresqlJitPackages.pg_partman (postgresql17JitPackages.pg_partman)
- postgresqlPackages.pg_partman (postgresql17Packages.pg_partman)

---

The build failures for x86_64-darwin seem to be because postgresql doesn't build for those versions.
