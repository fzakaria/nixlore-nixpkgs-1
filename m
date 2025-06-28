From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.2.2 -> 1.3.2
Date: Sat, 28 Jun 2025 16:54:16 +0000
Message-ID: <409698.c3015752527@nixpkgs.nixlore.dev>
In-Reply-To: <409698@nixpkgs.nixlore.dev>
References: <409698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409698#issuecomment-3015752527
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 409698`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/15945912316

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 5 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python3Packages.duckdb
- python3Packages.duckdb.dist (python3Packages.duckdb.dist.dist)

---
### `aarch64-linux` (sandbox = true)

  :x: 3 packages failed to build:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)

  :white_check_mark: 2 packages built:

- python3Packages.duckdb
- python3Packages.duckdb.dist (python3Packages.duckdb.dist.dist)

---

Error logs: `aarch64-linux`

duckdb
<pre>[3785/3788] (99%): test/geoparquet/unsupported.test
[3786/3788] (99%): test/geoparquet/mixed.test
[3787/3788] (99%): test/geoparquet/roundtrip.test
[3788/3788] (100%): test/geoparquet/roundtrip.test
===============================================================================
test cases:   3788 |   3787 passed | 1 failed | 66 skipped
assertions: 404242 | 404241 passed | 1 failed | 66 skipped

Skipped tests for the following reasons:
require block_size: 2
require exact_vector_size: 2
require httpfs: 35
require inet: 2
require longdouble: 2
require spatial: 5
require windows: 3
require-env LOCAL_EXTENSION_REPO: 13
require-env RUN_EXTENSION_UPDATE_TEST: 1
require-env TEST_PERSISTENT_SECRETS_AVAILABLE: 1
</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python3Packages.duckdb
- python3Packages.duckdb.dist (python3Packages.duckdb.dist.dist)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python3Packages.duckdb
- python3Packages.duckdb.dist (python3Packages.duckdb.dist.dist)
