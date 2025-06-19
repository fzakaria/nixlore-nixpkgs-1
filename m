From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Thu, 19 Jun 2025 19:44:33 +0000
Message-ID: <392710.r2943883180@nixpkgs.nixlore.dev>
In-Reply-To: <392710@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#pullrequestreview-2943883180
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 392710`
Commit: `03f95dfca1c07b6dbcf45f4d4f65b63cdef30cbf`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- postgresql13Packages.pgvectorscale
- postgresql14Packages.pgvectorscale
- postgresql14Packages.pgx_ulid
- postgresql15Packages.pgvectorscale
- postgresql15Packages.pgx_ulid
- postgresql16Packages.pgvectorscale
- postgresql16Packages.pgx_ulid
- postgresqlPackages.pgvectorscale (postgresql17Packages.pgvectorscale)
- postgresqlPackages.pgx_ulid (postgresql17Packages.pgx_ulid)

  :white_check_mark: 6 packages built:

- cargo-pgrx (cargo-pgrx_0_14_1)
- postgresql13Packages.vectorchord
- postgresql14Packages.vectorchord
- postgresql15Packages.vectorchord
- postgresql16Packages.vectorchord
- postgresqlPackages.vectorchord (postgresql17Packages.vectorchord)

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- postgresql13Packages.pgvectorscale
- postgresql14Packages.pgvectorscale
- postgresql14Packages.pgx_ulid
- postgresql15Packages.pgvectorscale
- postgresql15Packages.pgx_ulid
- postgresql16Packages.pgvectorscale
- postgresql16Packages.pgx_ulid
- postgresqlPackages.pgvectorscale (postgresql17Packages.pgvectorscale)
- postgresqlPackages.pgx_ulid (postgresql17Packages.pgx_ulid)

  :white_check_mark: 6 packages built:

- cargo-pgrx (cargo-pgrx_0_14_1)
- postgresql13Packages.vectorchord
- postgresql14Packages.vectorchord
- postgresql15Packages.vectorchord
- postgresql16Packages.vectorchord
- postgresqlPackages.vectorchord (postgresql17Packages.vectorchord)

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- cargo-pgrx (cargo-pgrx_0_14_1)

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- cargo-pgrx (cargo-pgrx_0_14_1)
