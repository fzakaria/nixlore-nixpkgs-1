From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] postgresqlPackages.citus: 12.1.6 -> 13.0.0
Date: Sat, 01 Feb 2025 18:16:09 +0000
Message-ID: <378485.c2629055557@nixpkgs.nixlore.dev>
In-Reply-To: <378485@nixpkgs.nixlore.dev>
References: <378485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378485#issuecomment-2629055557
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 378485`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- postgresql13JitPackages.citus
- postgresql13Packages.citus

  :white_check_mark: 8 packages built:

- postgresql14JitPackages.citus
- postgresql14Packages.citus
- postgresql15JitPackages.citus
- postgresql15Packages.citus
- postgresqlJitPackages.citus (postgresql16JitPackages.citus)
- postgresqlPackages.citus (postgresql16Packages.citus)
- postgresql17JitPackages.citus
- postgresql17Packages.citus

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- postgresql13JitPackages.citus
- postgresql13Packages.citus

  :white_check_mark: 8 packages built:

- postgresql14JitPackages.citus
- postgresql14Packages.citus
- postgresql15JitPackages.citus
- postgresql15Packages.citus
- postgresqlJitPackages.citus (postgresql16JitPackages.citus)
- postgresqlPackages.citus (postgresql16Packages.citus)
- postgresql17JitPackages.citus
- postgresql17Packages.citus

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- postgresql13JitPackages.citus
- postgresql13Packages.citus

  :x: 4 packages failed to build:

- postgresqlJitPackages.citus (postgresql16JitPackages.citus)
- postgresqlPackages.citus (postgresql16Packages.citus)
- postgresql17JitPackages.citus
- postgresql17Packages.citus

  :white_check_mark: 4 packages built:

- postgresql14JitPackages.citus
- postgresql14Packages.citus
- postgresql15JitPackages.citus
- postgresql15Packages.citus

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- postgresql13JitPackages.citus
- postgresql13Packages.citus

  :x: 4 packages failed to build:

- postgresqlJitPackages.citus (postgresql16JitPackages.citus)
- postgresqlPackages.citus (postgresql16Packages.citus)
- postgresql17JitPackages.citus
- postgresql17Packages.citus

  :white_check_mark: 4 packages built:

- postgresql14JitPackages.citus
- postgresql14Packages.citus
- postgresql15JitPackages.citus
- postgresql15Packages.citus

---

darwin for pg 16 and 17 was broken before already.
