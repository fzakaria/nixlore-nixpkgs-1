From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spacecookie: 1.0.0.2 -> 1.0.0.3
Date: Sat, 03 May 2025 15:22:29 +0000
Message-ID: <403927.c2848672180@nixpkgs.nixlore.dev>
In-Reply-To: <403927@nixpkgs.nixlore.dev>
References: <403927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403927#issuecomment-2848672180
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403927`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- haskellPackages.spacecookie
- haskellPackages.spacecookie.doc
- spacecookie

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- haskellPackages.spacecookie
- haskellPackages.spacecookie.doc
- spacecookie

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- haskellPackages.spacecookie
- haskellPackages.spacecookie.doc
- spacecookie

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- haskellPackages.spacecookie
- haskellPackages.spacecookie.doc
- spacecookie

---

Darwin fails on the integration tests, which try to start up a server, so might be a sandbox issue (?).
