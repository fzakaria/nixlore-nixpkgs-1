From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] docker-compose: 2.30.0 -> 2.30.3
Date: Tue, 10 Dec 2024 08:37:46 +0000
Message-ID: <362310.c2530807749@nixpkgs.nixlore.dev>
In-Reply-To: <362310@nixpkgs.nixlore.dev>
References: <362310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362310#issuecomment-2530807749
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 362310`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- charliecloud
- fn-cli

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- fn-cli

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- fn-cli

---

Odd.. when I tried to build only those packages, it worked fine.

tests.devShellTools.nixos fails because I don't have an aarch64-linux builder available, so that shouldn't be a blocker.
