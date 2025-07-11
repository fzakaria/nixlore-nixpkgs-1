From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] crabfit-api: regenerate lockfile
Date: Fri, 11 Jul 2025 15:07:53 +0000
Message-ID: <424337.c3062674645@nixpkgs.nixlore.dev>
In-Reply-To: <424337@nixpkgs.nixlore.dev>
References: <424337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424337#issuecomment-3062674645
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424337  -p crabfit-api -p nixosTests.crabfit`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16223093264

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.crabfit

  :white_check_mark: 1 package built:

- crabfit-api

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- nixosTests.crabfit

  :white_check_mark: 1 package built:

- crabfit-api

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- crabfit-api

  :white_check_mark: 1 test built:

- nixosTests.crabfit

---

Error logs: `x86_64-darwin`

crabfit-api
<pre>   Compiling zerofrom-derive v0.1.6
   Compiling yoke-derive v0.8.0
   Compiling bytes v1.10.1
   Compiling value-bag v1.11.1
   Compiling log v0.4.27
   Compiling zerovec-derive v0.11.1
   Compiling futures-io v0.3.31
   Compiling parking_lot_core v0.9.11
   Compiling itoa v1.0.15
   Compiling displaydoc v0.2.5
   Compiling shlex v1.3.0
   Compiling futures-sink v0.3.31
   Compiling slab v0.4.10
   Compiling cc v1.2.29
   Compiling parking_lot v0.12.4
   Compiling tokio-macros v2.5.0
   Compiling mio v1.0.4
   Compiling signal-hook-registry v1.4.5
   Compiling socket2 v0.5.10
   Compiling getrandom v0.3.3</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 test built:

- nixosTests.crabfit

  :white_check_mark: 1 package built:

- crabfit-api
