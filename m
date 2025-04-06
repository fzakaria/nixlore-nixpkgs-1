From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.11] authentik,authentik.outposts.{ldap,radius}: 2024.12.1 -> 2024.12.4
Date: Sun, 06 Apr 2025 08:20:35 +0000
Message-ID: <394899.c2781302432@nixpkgs.nixlore.dev>
In-Reply-To: <394899@nixpkgs.nixlore.dev>
References: <394899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394899#issuecomment-2781302432
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 394899`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- authentik
- authentik-outposts.ldap
- authentik-outposts.radius

---
### `aarch64-linux`

  :x: 1 package failed to build:

- authentik

  :white_check_mark: 2 packages built:

- authentik-outposts.ldap
- authentik-outposts.radius

---

The failure is a hash mismatch for aarch64:
```
hash mismatch in fixed-output derivation '/nix/store/adkfzhy2a5m9wyj11mbjimpplznb764b-authentik-website-deps-2024.12.4.drv':
         specified: sha256-SONw9v67uuVk8meRIuS1KaBGbej6Gbz6nZxPDnHfCwQ=
            got:    sha256-QON8HcPMHvqvKyzYNRAAfwTcdP/TtxOaDsEAbiAsskU=
```
Is this expected?
