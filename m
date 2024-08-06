From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.samarium: 0.5.3 -> 0.6.2
Date: Tue, 06 Aug 2024 04:39:36 +0000
Message-ID: <330957.c2270367774@nixpkgs.nixlore.dev>
In-Reply-To: <330957@nixpkgs.nixlore.dev>
References: <330957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330957#issuecomment-2270367774
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 330957` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages built:

- nixpkgs-manual
- python311Packages.samarium
- python311Packages.samarium.dist
- python312Packages.samarium
- python312Packages.samarium.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

nixpkgs-manual:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

python311Packages.samarium.dist:

got build log for '/nix/store/nrsh7sbqrlwri50xk2mf2q900iynr288-python3.11-samarium-0.6.2-dist' from 'daemon'
When evaluating attribute ‘python311Packages.samarium.dist’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/samarium/default.nix:30:
```
   |
30 |     description = "The Samarium Programming Language";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.samarium:

got build log for '/nix/store/6cb25bzbb8b9raz2hyznji7vm1jddkj8-python3.11-samarium-0.6.2' from 'daemon'
When evaluating attribute ‘python311Packages.samarium’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/samarium/default.nix:30:
```
   |
30 |     description = "The Samarium Programming Language";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.samarium.dist:

got build log for '/nix/store/iachqb1j97qpkigfrmarv5sfk9bxn2az-python3.12-samarium-0.6.2-dist' from 'daemon'
When evaluating attribute ‘python312Packages.samarium.dist’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/samarium/default.nix:30:
```
   |
30 |     description = "The Samarium Programming Language";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.samarium:

got build log for '/nix/store/gqyba980v7p83qq3jj5c7f08864mn0dr-python3.12-samarium-0.6.2' from 'daemon'
When evaluating attribute ‘python312Packages.samarium’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/samarium/default.nix:30:
```
   |
30 |     description = "The Samarium Programming Language";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
