From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.postgres-websockets: adopt & unbreak
Date: Wed, 19 Mar 2025 21:05:41 +0000
Message-ID: <391290.c2738111946@nixpkgs.nixlore.dev>
In-Reply-To: <391290@nixpkgs.nixlore.dev>
References: <391290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391290#issuecomment-2738111946
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 391290`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- haskellPackages.postgres-websockets
- haskellPackages.postgres-websockets.doc

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- haskellPackages.postgres-websockets
- haskellPackages.postgres-websockets.doc

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- haskellPackages.postgres-websockets
- haskellPackages.postgres-websockets.doc

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- haskellPackages.postgres-websockets
- haskellPackages.postgres-websockets.doc

---

Darwin breaks.. because GHC 9.8 can't be build in the first place.
