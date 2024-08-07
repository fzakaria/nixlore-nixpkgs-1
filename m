From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-restful: drop nose dependency
Date: Wed, 07 Aug 2024 19:14:40 +0000
Message-ID: <330876.c2274174957@nixpkgs.nixlore.dev>
In-Reply-To: <330876@nixpkgs.nixlore.dev>
References: <330876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330876#issuecomment-2274174957
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 330876` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

7 packages built:

- changedetection-io
- changedetection-io.dist
- nixpkgs-manual
- python311Packages.flask-restful
- python311Packages.flask-restful.dist
- python312Packages.flask-restful
- python312Packages.flask-restful.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

nixpkgs-manual:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

python311Packages.flask-restful.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/adzzwzaqysbhwxjmc7k2dgka2l3y2464-python3.11-flask-restful-0.3.10-dist' from 'daemon'
When evaluating attribute ‘python311Packages.flask-restful.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flask-restful/default.nix:76:5:
```
   |
76 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.flask-restful:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/adlp6hq0ff9h6ki67gqpl82gsg1i35hv-python3.11-flask-restful-0.3.10' from 'daemon'
When evaluating attribute ‘python311Packages.flask-restful’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flask-restful/default.nix:76:5:
```
   |
76 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.flask-restful.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/j9254kby615b2mj6qdj7m2kn112sfmwj-python3.12-flask-restful-0.3.10-dist' from 'daemon'
When evaluating attribute ‘python312Packages.flask-restful.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flask-restful/default.nix:76:5:
```
   |
76 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.flask-restful:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/c0czn83fqkm45awxyjiyldx8wxkwyai4-python3.12-flask-restful-0.3.10' from 'daemon'
When evaluating attribute ‘python312Packages.flask-restful’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flask-restful/default.nix:76:5:
```
   |
76 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
