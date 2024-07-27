From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.gstools: init at 1.5.2; python312Packages.hankel: init at 1.2.2; python312Packages.pyevtk: init at 1.2.0
Date: Sat, 27 Jul 2024 13:04:40 +0000
Message-ID: <325617.c2254144485@nixpkgs.nixlore.dev>
In-Reply-To: <325617@nixpkgs.nixlore.dev>
References: <325617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325617#issuecomment-2254144485
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 325617` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

13 packages built:

- nixpkgs-manual
- python311Packages.gstools
- python311Packages.gstools.dist
- python311Packages.hankel
- python311Packages.hankel.dist
- python311Packages.pyevtk
- python311Packages.pyevtk.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.hankel
- python312Packages.hankel.dist
- python312Packages.pyevtk
- python312Packages.pyevtk.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

nixpkgs-manual:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

python311Packages.gstools.dist:

got build log for '/nix/store/dys4krjzwybkihg14bzb05r2s83kqkbx-python3.11-gstools-1.6.0-dist' from 'daemon'
When evaluating attribute ‘python311Packages.gstools.dist’:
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

got build log for '/nix/store/v2p0kciwidf7r2nwn08g3xf6sm9985na-python3.11-gstools-1.6.0' from 'daemon'
When evaluating attribute ‘python311Packages.gstools’:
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

got build log for '/nix/store/xm4vcypzybrn74rzk0ww3dfjks5p7dpk-python3.12-gstools-1.6.0-dist' from 'daemon'
When evaluating attribute ‘python312Packages.gstools.dist’:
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

got build log for '/nix/store/iynzw1b0g6csnyg77n0nm1rqs4y813ja-python3.12-gstools-1.6.0' from 'daemon'
When evaluating attribute ‘python312Packages.gstools’:
warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/gstools/default.nix:61:5:
```
   |
61 |     license = lib.licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
