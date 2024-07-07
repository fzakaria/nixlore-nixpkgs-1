From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.pony: fix python3.12 compat, fix flask-mailman, fix flask-security-too
Date: Sun, 07 Jul 2024 07:47:22 +0000
Message-ID: <325181.c2212358066@nixpkgs.nixlore.dev>
In-Reply-To: <325181@nixpkgs.nixlore.dev>
References: <325181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325181#issuecomment-2212358066
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 325181` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and are new build failures:

- agda-pkg: plain log <https://termbin.com/zvul>
- agda-pkg.dist: plain log <https://termbin.com/vztb>
- tribler: log was empty

22 packages built:

- mutmut
- mutmut.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python311Packages.flask-mailman
- python311Packages.flask-mailman.dist
- python311Packages.flask-security-too
- python311Packages.flask-security-too.dist
- python311Packages.pony
- python311Packages.pony.dist
- python311Packages.ponywhoosh
- python311Packages.ponywhoosh.dist
- python312Packages.flask-mailman
- python312Packages.flask-mailman.dist
- python312Packages.flask-security-too
- python312Packages.flask-security-too.dist
- python312Packages.pony
- python312Packages.pony.dist
- python312Packages.ponywhoosh
- python312Packages.ponywhoosh.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python311Packages.ponywhoosh.dist:

got build log for '/nix/store/h91ma0rjsc3kbxkdw6cnvvrn5nszn1dq-python3.11-ponywhoosh-1.7.8-dist' from 'daemon'
When evaluating attribute ‘python311Packages.ponywhoosh.dist’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/ponywhoosh/default.nix:26:
```
   |
26 |     description = "Make your database over PonyORM searchable";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python311Packages.ponywhoosh:

got build log for '/nix/store/s7x8vzwnidih2pyddiv3nsyc9waflq87-python3.11-ponywhoosh-1.7.8' from 'daemon'
When evaluating attribute ‘python311Packages.ponywhoosh’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/ponywhoosh/default.nix:26:
```
   |
26 |     description = "Make your database over PonyORM searchable";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python312Packages.ponywhoosh.dist:

got build log for '/nix/store/p0grs3dhqsyjvqkgn5vljqwdl3kndrj9-python3.12-ponywhoosh-1.7.8-dist' from 'daemon'
When evaluating attribute ‘python312Packages.ponywhoosh.dist’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/ponywhoosh/default.nix:26:
```
   |
26 |     description = "Make your database over PonyORM searchable";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python312Packages.ponywhoosh:

got build log for '/nix/store/jkirpmb8vkv9g8di671pbmcivig0fbj1-python3.12-ponywhoosh-1.7.8' from 'daemon'
When evaluating attribute ‘python312Packages.ponywhoosh’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/ponywhoosh/default.nix:26:
```
   |
26 |     description = "Make your database over PonyORM searchable";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md
