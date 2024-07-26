From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.gstools: init at 1.5.2; python312Packages.hankel: init at 1.2.2; python312Packages.pyevtk: init at 1.2.0
Date: Fri, 26 Jul 2024 18:14:05 +0000
Message-ID: <325617.c2253249707@nixpkgs.nixlore.dev>
In-Reply-To: <325617@nixpkgs.nixlore.dev>
References: <325617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325617#issuecomment-2253249707
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 325617` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- python311Packages.gstools: log was empty
- python311Packages.gstools.dist: log was empty
- python312Packages.gstools: log was empty
- python312Packages.gstools.dist: log was empty

8 packages built:

- python311Packages.hankel
- python311Packages.hankel.dist
- python311Packages.pyevtk
- python311Packages.pyevtk.dist
- python312Packages.hankel
- python312Packages.hankel.dist
- python312Packages.pyevtk
- python312Packages.pyevtk.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python311Packages.gstools.dist:

warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/gstools/default.nix:61:5:
```
   |
61 |     license = lib.licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python311Packages.gstools:

warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/gstools/default.nix:61:5:
```
   |
61 |     license = lib.licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python312Packages.gstools.dist:

warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/gstools/default.nix:61:5:
```
   |
61 |     license = lib.licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python312Packages.gstools:

warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/gstools/default.nix:61:5:
```
   |
61 |     license = lib.licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
