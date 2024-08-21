From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.green: remove failing test
Date: Wed, 21 Aug 2024 07:11:46 +0000
Message-ID: <335757.c2301302472@nixpkgs.nixlore.dev>
In-Reply-To: <335757@nixpkgs.nixlore.dev>
References: <335757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335757#issuecomment-2301302472
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 335757` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

4 packages built:

- python311Packages.green
- python311Packages.green.dist
- python312Packages.green
- python312Packages.green.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python311Packages.green.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/iy850lq6kzrz98qxki5lf1hblfmg5wz0-python3.11-green-4.0.2-dist' from 'daemon'
When evaluating attribute ‘python311Packages.green.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/green/default.nix:51:5:
```
   |
51 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.green:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/876cs87n2v0mjhl3xc1ak6gxvlvi34ka-python3.11-green-4.0.2' from 'daemon'
When evaluating attribute ‘python311Packages.green’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/green/default.nix:51:5:
```
   |
51 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.green.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/ldyn50jvn7wr4f1rfr25ma5xgw9f8www-python3.12-green-4.0.2-dist' from 'daemon'
When evaluating attribute ‘python312Packages.green.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/green/default.nix:51:5:
```
   |
51 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.green:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/gj1ki4lykgp0pgbwlp5n1y8j09vc3rs8-python3.12-green-4.0.2' from 'daemon'
When evaluating attribute ‘python312Packages.green’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/green/default.nix:51:5:
```
   |
51 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
