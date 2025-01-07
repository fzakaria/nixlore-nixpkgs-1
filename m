From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgx_ulid: init at 0.2.0
Date: Tue, 07 Jan 2025 18:32:57 +0000
Message-ID: <371463.c2575974643@nixpkgs.nixlore.dev>
In-Reply-To: <371463@nixpkgs.nixlore.dev>
References: <371463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371463#issuecomment-2575974643
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371463`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- postgresql13JitPackages.pgx_ulid
- postgresql13Packages.pgx_ulid

  :white_check_mark: 8 packages built:

- postgresql14JitPackages.pgx_ulid
- postgresql14Packages.pgx_ulid
- postgresql15JitPackages.pgx_ulid
- postgresql15Packages.pgx_ulid
- postgresql16JitPackages.pgx_ulid
- postgresql16Packages.pgx_ulid
- postgresqlJitPackages.pgx_ulid (postgresql17JitPackages.pgx_ulid)
- postgresqlPackages.pgx_ulid (postgresql17Packages.pgx_ulid)

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- postgresql13JitPackages.pgx_ulid
- postgresql13Packages.pgx_ulid

  :x: 8 packages failed to build:

- postgresql14JitPackages.pgx_ulid
- postgresql14Packages.pgx_ulid
- postgresql15JitPackages.pgx_ulid
- postgresql15Packages.pgx_ulid
- postgresql16JitPackages.pgx_ulid
- postgresql16Packages.pgx_ulid
- postgresqlJitPackages.pgx_ulid (postgresql17JitPackages.pgx_ulid)
- postgresqlPackages.pgx_ulid (postgresql17Packages.pgx_ulid)

---

Now we only need to figure out darwin.
