From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synlig: 2023-11-28 -> 2024-08-07
Date: Sun, 11 Aug 2024 13:29:33 +0000
Message-ID: <332956.c2282762067@nixpkgs.nixlore.dev>
In-Reply-To: <332956@nixpkgs.nixlore.dev>
References: <332956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332956#issuecomment-2282762067
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 332956` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- yosys-synlig

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

yosys-synlig:

got build log for '/nix/store/6khh987rxbfvf6vklvml4212kpyk4cj0-yosys-synlig-2024-08-07' from 'daemon'
When evaluating attribute ‘yosys-synlig’:
warning: attribute-typo
A likely typo in the `GIT_VERSION` argument was found, did you mean `version`?

Near pkgs/development/compilers/yosys/plugins/synlig.nix:18:3:
```
   |
18 |   GIT_VERSION = "2024-08-07-fd4b2bd";
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
