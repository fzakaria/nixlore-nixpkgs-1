From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbor-diag: 0.8.8 -> 0.9.6
Date: Thu, 01 May 2025 13:41:50 +0000
Message-ID: <368903.c2844868950@nixpkgs.nixlore.dev>
In-Reply-To: <368903@nixpkgs.nixlore.dev>
References: <368903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368903#issuecomment-2844868950
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 368903`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cbor-diag
- compactor

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- cbor-diag
- compactor

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- compactor

  :white_check_mark: 1 package built:

- cbor-diag

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- compactor

  :white_check_mark: 1 package built:

- cbor-diag

---

On darwin, compactor was already broken before for master, so not a regression.
