From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jsonslicer: 0.1.7 -> 0.1.8
Date: Thu, 01 Aug 2024 09:11:38 +0000
Message-ID: <331376.c2262520040@nixpkgs.nixlore.dev>
In-Reply-To: <331376@nixpkgs.nixlore.dev>
References: <331376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331376#issuecomment-2262520040
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 331376` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

4 packages built:

- python311Packages.jsonslicer
- python311Packages.jsonslicer.dist
- python312Packages.jsonslicer
- python312Packages.jsonslicer.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python311Packages.jsonslicer.dist:

got build log for '/nix/store/8srprcbif5hipx48slsk94lrqbfiaw0y-python3.11-jsonslicer-0.1.8-dist' from 'daemon'
When evaluating attribute ‘python311Packages.jsonslicer.dist’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/jsonslicer/default.nix:33:
```
   |
33 |     description = "Stream JSON parser for Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.jsonslicer:

got build log for '/nix/store/gs7zy00y7nkx4p76k952yvszd4gawbjx-python3.11-jsonslicer-0.1.8' from 'daemon'
When evaluating attribute ‘python311Packages.jsonslicer’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/jsonslicer/default.nix:33:
```
   |
33 |     description = "Stream JSON parser for Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.jsonslicer.dist:

got build log for '/nix/store/pp7jsz4qxff9qgyh0anbw7klcff0sq3w-python3.12-jsonslicer-0.1.8-dist' from 'daemon'
When evaluating attribute ‘python312Packages.jsonslicer.dist’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/jsonslicer/default.nix:33:
```
   |
33 |     description = "Stream JSON parser for Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.jsonslicer:

got build log for '/nix/store/i946mah1gc3wa0sjnwhhgg9xvzllxmhs-python3.12-jsonslicer-0.1.8' from 'daemon'
When evaluating attribute ‘python312Packages.jsonslicer’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/jsonslicer/default.nix:33:
```
   |
33 |     description = "Stream JSON parser for Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
