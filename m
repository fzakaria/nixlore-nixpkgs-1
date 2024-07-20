From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.7.5919 -> 2.1.17
Date: Sat, 20 Jul 2024 09:36:29 +0000
Message-ID: <328562.c2241062120@nixpkgs.nixlore.dev>
In-Reply-To: <328562@nixpkgs.nixlore.dev>
References: <328562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328562#issuecomment-2241062120
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 328562` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- pcsx2

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

pcsx2:

got build log for '/nix/store/99j9q8k6118gyz2fgva4cdrwarw0f87g-pcsx2-2.1.17' from 'daemon'
When evaluating attribute ‘pcsx2’:
warning: unused-argument
Unused argument: `fetchFromGitHub`.
Near pkgs/by-name/pc/pcsx2/package.nix:9:3:
```
  |
9 |   fetchFromGitHub,
  |   ^
```
