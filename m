From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages: refactor finalAttrs support
Date: Sat, 12 Apr 2025 19:20:37 +0000
Message-ID: <398194.c2798983251@nixpkgs.nixlore.dev>
In-Reply-To: <398194@nixpkgs.nixlore.dev>
References: <398194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398194#issuecomment-2798983251
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 398194`

---
### `x86_64-linux`

  :white_check_mark: 38 packages built:

- postgresql13JitPackages.age
- postgresql13JitPackages.apache_datasketches
- postgresql13JitPackages.pg_hint_plan
- postgresql13JitPackages.pgaudit
- postgresql13Packages.age
- postgresql13Packages.apache_datasketches
- postgresql13Packages.pg_hint_plan
- postgresql13Packages.pgaudit
- postgresql14JitPackages.age
- postgresql14JitPackages.apache_datasketches
- postgresql14JitPackages.pg_hint_plan
- postgresql14JitPackages.pgaudit
- postgresql14Packages.age
- postgresql14Packages.apache_datasketches
- postgresql14Packages.pg_hint_plan
- postgresql14Packages.pgaudit
- postgresql15JitPackages.age
- postgresql15JitPackages.apache_datasketches
- postgresql15JitPackages.pg_hint_plan
- postgresql15JitPackages.pgaudit
- postgresql15Packages.age
- postgresql15Packages.apache_datasketches
- postgresql15Packages.pg_hint_plan
- postgresql15Packages.pgaudit
- postgresql16JitPackages.age
- postgresql16JitPackages.apache_datasketches
- postgresql16JitPackages.pg_hint_plan
- postgresql16JitPackages.pgaudit
- postgresql16Packages.age
- postgresql16Packages.apache_datasketches
- postgresql16Packages.pg_hint_plan
- postgresql16Packages.pgaudit
- postgresqlJitPackages.apache_datasketches (postgresql17JitPackages.apache_datasketches)
- postgresqlJitPackages.pg_hint_plan (postgresql17JitPackages.pg_hint_plan)
- postgresqlJitPackages.pgaudit (postgresql17JitPackages.pgaudit)
- postgresqlPackages.apache_datasketches (postgresql17Packages.apache_datasketches)
- postgresqlPackages.pg_hint_plan (postgresql17Packages.pg_hint_plan)
- postgresqlPackages.pgaudit (postgresql17Packages.pgaudit)

---
### `aarch64-linux`

  :white_check_mark: 38 packages built:

- postgresql13JitPackages.age
- postgresql13JitPackages.apache_datasketches
- postgresql13JitPackages.pg_hint_plan
- postgresql13JitPackages.pgaudit
- postgresql13Packages.age
- postgresql13Packages.apache_datasketches
- postgresql13Packages.pg_hint_plan
- postgresql13Packages.pgaudit
- postgresql14JitPackages.age
- postgresql14JitPackages.apache_datasketches
- postgresql14JitPackages.pg_hint_plan
- postgresql14JitPackages.pgaudit
- postgresql14Packages.age
- postgresql14Packages.apache_datasketches
- postgresql14Packages.pg_hint_plan
- postgresql14Packages.pgaudit
- postgresql15JitPackages.age
- postgresql15JitPackages.apache_datasketches
- postgresql15JitPackages.pg_hint_plan
- postgresql15JitPackages.pgaudit
- postgresql15Packages.age
- postgresql15Packages.apache_datasketches
- postgresql15Packages.pg_hint_plan
- postgresql15Packages.pgaudit
- postgresql16JitPackages.age
- postgresql16JitPackages.apache_datasketches
- postgresql16JitPackages.pg_hint_plan
- postgresql16JitPackages.pgaudit
- postgresql16Packages.age
- postgresql16Packages.apache_datasketches
- postgresql16Packages.pg_hint_plan
- postgresql16Packages.pgaudit
- postgresqlJitPackages.apache_datasketches (postgresql17JitPackages.apache_datasketches)
- postgresqlJitPackages.pg_hint_plan (postgresql17JitPackages.pg_hint_plan)
- postgresqlJitPackages.pgaudit (postgresql17JitPackages.pgaudit)
- postgresqlPackages.apache_datasketches (postgresql17Packages.apache_datasketches)
- postgresqlPackages.pg_hint_plan (postgresql17Packages.pg_hint_plan)
- postgresqlPackages.pgaudit (postgresql17Packages.pgaudit)

---
### `x86_64-darwin`

  :white_check_mark: 38 packages built:

- postgresql13JitPackages.age
- postgresql13JitPackages.apache_datasketches
- postgresql13JitPackages.pg_hint_plan
- postgresql13JitPackages.pgaudit
- postgresql13Packages.age
- postgresql13Packages.apache_datasketches
- postgresql13Packages.pg_hint_plan
- postgresql13Packages.pgaudit
- postgresql14JitPackages.age
- postgresql14JitPackages.apache_datasketches
- postgresql14JitPackages.pg_hint_plan
- postgresql14JitPackages.pgaudit
- postgresql14Packages.age
- postgresql14Packages.apache_datasketches
- postgresql14Packages.pg_hint_plan
- postgresql14Packages.pgaudit
- postgresql15JitPackages.age
- postgresql15JitPackages.apache_datasketches
- postgresql15JitPackages.pg_hint_plan
- postgresql15JitPackages.pgaudit
- postgresql15Packages.age
- postgresql15Packages.apache_datasketches
- postgresql15Packages.pg_hint_plan
- postgresql15Packages.pgaudit
- postgresql16JitPackages.age
- postgresql16JitPackages.apache_datasketches
- postgresql16JitPackages.pg_hint_plan
- postgresql16JitPackages.pgaudit
- postgresql16Packages.age
- postgresql16Packages.apache_datasketches
- postgresql16Packages.pg_hint_plan
- postgresql16Packages.pgaudit
- postgresqlJitPackages.apache_datasketches (postgresql17JitPackages.apache_datasketches)
- postgresqlJitPackages.pg_hint_plan (postgresql17JitPackages.pg_hint_plan)
- postgresqlJitPackages.pgaudit (postgresql17JitPackages.pgaudit)
- postgresqlPackages.apache_datasketches (postgresql17Packages.apache_datasketches)
- postgresqlPackages.pg_hint_plan (postgresql17Packages.pg_hint_plan)
- postgresqlPackages.pgaudit (postgresql17Packages.pgaudit)

---
### `aarch64-darwin`

  :white_check_mark: 38 packages built:

- postgresql13JitPackages.age
- postgresql13JitPackages.apache_datasketches
- postgresql13JitPackages.pg_hint_plan
- postgresql13JitPackages.pgaudit
- postgresql13Packages.age
- postgresql13Packages.apache_datasketches
- postgresql13Packages.pg_hint_plan
- postgresql13Packages.pgaudit
- postgresql14JitPackages.age
- postgresql14JitPackages.apache_datasketches
- postgresql14JitPackages.pg_hint_plan
- postgresql14JitPackages.pgaudit
- postgresql14Packages.age
- postgresql14Packages.apache_datasketches
- postgresql14Packages.pg_hint_plan
- postgresql14Packages.pgaudit
- postgresql15JitPackages.age
- postgresql15JitPackages.apache_datasketches
- postgresql15JitPackages.pg_hint_plan
- postgresql15JitPackages.pgaudit
- postgresql15Packages.age
- postgresql15Packages.apache_datasketches
- postgresql15Packages.pg_hint_plan
- postgresql15Packages.pgaudit
- postgresql16JitPackages.age
- postgresql16JitPackages.apache_datasketches
- postgresql16JitPackages.pg_hint_plan
- postgresql16JitPackages.pgaudit
- postgresql16Packages.age
- postgresql16Packages.apache_datasketches
- postgresql16Packages.pg_hint_plan
- postgresql16Packages.pgaudit
- postgresqlJitPackages.apache_datasketches (postgresql17JitPackages.apache_datasketches)
- postgresqlJitPackages.pg_hint_plan (postgresql17JitPackages.pg_hint_plan)
- postgresqlJitPackages.pgaudit (postgresql17JitPackages.pgaudit)
- postgresqlPackages.apache_datasketches (postgresql17Packages.apache_datasketches)
- postgresqlPackages.pg_hint_plan (postgresql17Packages.pg_hint_plan)
- postgresqlPackages.pgaudit (postgresql17Packages.pgaudit)
