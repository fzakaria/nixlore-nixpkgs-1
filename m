From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sharkey: init at 2025.4.3
Date: Tue, 01 Jul 2025 08:09:46 +0000
Message-ID: <411635.c3022483134@nixpkgs.nixlore.dev>
In-Reply-To: <411635@nixpkgs.nixlore.dev>
References: <411635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411635#issuecomment-3022483134
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried once more and this time, aarch64-linux builds fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411635`
Commit: `f4cd63dddaf97748092a49bb5e6a97c2d9730f31`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- sharkey

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- sharkey

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- sharkey

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- sharkey

---

x86_64-darwin ends like this:
```
/private/tmp/nix-build-sharkey-2025.4.3.drv-0/source
/private/tmp/nix-build-sharkey-2025.4.3.drv-0/source/node_modules/.pnpm/node_modules/re2 /private/tmp/nix-build-sharkey-2025.4.3.drv-0/source
.: Running install script...
.: Running install script, failed in 29.6s
. install$
[... tons of blank lines ...]
└─ Failed in 29.6s at /private/tmp/nix-build-sharkey-2025.4.3.drv-0/source/node_modules/.pnpm/re2@1.21.4/node_modules/re2
 ELIFECYCLE  Command failed with exit code 1.
```
Any idea? If not, then marking as broken on that platform should also be sufficient.
