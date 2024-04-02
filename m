From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.limits: fix build failure
Date: Tue, 02 Apr 2024 18:59:50 +0000
Message-ID: <301013.c2032836466@nixpkgs.nixlore.dev>
In-Reply-To: <301013@nixpkgs.nixlore.dev>
References: <301013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301013#issuecomment-2032836466
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 301013` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist
- python311Packages.flask-appbuilder
- python311Packages.flask-appbuilder.dist

  5 packages failed to build and already failed to build on hydra master:

- fit-trackee: log was empty
- irrd: log was empty
- python312Packages.flask-limiter: log was empty
- python312Packages.limits: plain log <https://termbin.com/ruu1>
- python312Packages.slowapi: log was empty

  5 packages failed to build and are new build failures:

- fit-trackee.dist: log was empty
- irrd.dist: log was empty
- python312Packages.flask-limiter.dist: log was empty
- python312Packages.limits.dist: plain log <https://termbin.com/gre0>
- python312Packages.slowapi.dist: log was empty

14 packages built:

- calibre-web
- calibre-web.dist
- libretranslate (python311Packages.libretranslate)
- libretranslate.dist (python311Packages.libretranslate.dist)
- octoprint
- octoprint.dist
- python311Packages.flask-limiter
- python311Packages.flask-limiter.dist
- python311Packages.limits
- python311Packages.limits.dist
- python311Packages.slowapi
- python311Packages.slowapi.dist
- theharvester
- theharvester.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python311Packages.flask-limiter.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/mgk4hkh1ws3wrimxdd7056ri54svfmwb-python3.11-flask-limiter-3.5.1-dist' from 'daemon'
When evaluating attribute ‘python311Packages.flask-limiter.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flask-limiter/default.nix:97:5:
```
   |
97 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.flask-limiter:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/fs7q90zcvsd4r1sskhnqxw1dr1p1cicl-python3.11-flask-limiter-3.5.1' from 'daemon'
When evaluating attribute ‘python311Packages.flask-limiter’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flask-limiter/default.nix:97:5:
```
   |
97 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.limits.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/hy2q649fl407d1wvxfwmmrzgad1qz45x-python3.11-limits-3.9.0-dist' from 'daemon'
When evaluating attribute ‘python311Packages.limits.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/limits/default.nix:125:5:
```
    |
125 |     maintainers = with maintainers; [ ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.limits:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/rmxphk7q9fpzx3zrcggf4cw12xflbksh-python3.11-limits-3.9.0' from 'daemon'
When evaluating attribute ‘python311Packages.limits’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/limits/default.nix:125:5:
```
    |
125 |     maintainers = with maintainers; [ ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.flask-limiter.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flask-limiter/default.nix:97:5:
```
   |
97 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.flask-limiter:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flask-limiter/default.nix:97:5:
```
   |
97 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.limits.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/limits/default.nix:125:5:
```
    |
125 |     maintainers = with maintainers; [ ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.limits:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/limits/default.nix:125:5:
```
    |
125 |     maintainers = with maintainers; [ ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
