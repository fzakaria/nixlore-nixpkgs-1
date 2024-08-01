From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zchunk: 1.4.0 -> 1.5.1
Date: Thu, 01 Aug 2024 08:58:31 +0000
Message-ID: <331432.c2262462672@nixpkgs.nixlore.dev>
In-Reply-To: <331432@nixpkgs.nixlore.dev>
References: <331432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331432#issuecomment-2262462672
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 331432` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and already failed to build on hydra master:

- microdnf: plain log <https://termbin.com/jrby>
- python311Packages.conda: log was empty
- python312Packages.conda: log was empty

  2 packages failed to build and are new build failures:

- python311Packages.conda.dist: log was empty
- python312Packages.conda.dist: log was empty

44 packages built:

- createrepo_c
- dnf-plugins-core (python312Packages.dnf-plugins-core)
- dnf-plugins-core.man (python312Packages.dnf-plugins-core.man)
- dnf4
- dnf4.man
- dnf4.py
- dnf5
- dnf5.man
- libdnf
- libdnf.dev
- libdnf.py (python312Packages.libdnf ,python312Packages.libdnf.dev ,python312Packages.libdnf.py)
- libmamba
- librepo
- librepo.dev
- librepo.py (python312Packages.librepo ,python312Packages.librepo.dev ,python312Packages.librepo.py)
- libsolv
- micromamba
- python311Packages.conda-libmamba-solver
- python311Packages.conda-libmamba-solver.dist
- python311Packages.dnf-plugins-core
- python311Packages.dnf-plugins-core.man
- python311Packages.dnf4
- python311Packages.dnf4.man
- python311Packages.dnf4.py
- python311Packages.libdnf (python311Packages.libdnf.dev ,python311Packages.libdnf.py)
- python311Packages.libmambapy
- python311Packages.libmambapy.dist
- python311Packages.librepo (python311Packages.librepo.dev ,python311Packages.librepo.py)
- python312Packages.conda-libmamba-solver
- python312Packages.conda-libmamba-solver.dist
- python312Packages.dnf4
- python312Packages.dnf4.man
- python312Packages.dnf4.py
- python312Packages.libmambapy
- python312Packages.libmambapy.dist
- rpm-ostree
- rpm-ostree.dev
- rpm-ostree.devdoc
- rpm-ostree.man
- tdnf
- zchunk
- zchunk.dev
- zchunk.lib
- zchunk.man

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

createrepo_c:

warning: EvalError
Cannot evaluate attribute ‘createrepo_c’ in ‘/nix/store/7izz0k8gilnlz4wii96qkq0rb897r9s1-nixpkgs’.

dnf4:

warning: EvalError
Cannot evaluate attribute ‘dnf4’ in ‘/nix/store/7izz0k8gilnlz4wii96qkq0rb897r9s1-nixpkgs’.

dnf5:

warning: EvalError
Cannot evaluate attribute ‘dnf5’ in ‘/nix/store/7izz0k8gilnlz4wii96qkq0rb897r9s1-nixpkgs’.

libdnf:

warning: EvalError
Cannot evaluate attribute ‘libdnf’ in ‘/nix/store/7izz0k8gilnlz4wii96qkq0rb897r9s1-nixpkgs’.

libmamba:

warning: EvalError
Cannot evaluate attribute ‘libmamba’ in ‘/nix/store/7izz0k8gilnlz4wii96qkq0rb897r9s1-nixpkgs’.

librepo:

warning: EvalError
Cannot evaluate attribute ‘librepo’ in ‘/nix/store/7izz0k8gilnlz4wii96qkq0rb897r9s1-nixpkgs’.

libsolv:

warning: EvalError
Cannot evaluate attribute ‘libsolv’ in ‘/nix/store/7izz0k8gilnlz4wii96qkq0rb897r9s1-nixpkgs’.

microdnf:

warning: EvalError
Cannot evaluate attribute ‘microdnf’ in ‘/nix/store/7izz0k8gilnlz4wii96qkq0rb897r9s1-nixpkgs’.

micromamba:

warning: EvalError
Cannot evaluate attribute ‘micromamba’ in ‘/nix/store/7izz0k8gilnlz4wii96qkq0rb897r9s1-nixpkgs’.

python311Packages.conda-libmamba-solver.dist:

got build log for '/nix/store/nfb8s69lz0r49k80vpir6ahw7avb3xyv-python3.11-conda-libmamba-solver-24.7.0-dist' from 'daemon'
When evaluating attribute ‘python311Packages.conda-libmamba-solver.dist’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/conda-libmamba-solver/default.nix:40:
```
   |
40 |     description = "Libmamba based solver for conda";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.conda-libmamba-solver:

got build log for '/nix/store/m6gb3wrqhnqq5zcma8iwd29qhq24siv6-python3.11-conda-libmamba-solver-24.7.0' from 'daemon'
When evaluating attribute ‘python311Packages.conda-libmamba-solver’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/conda-libmamba-solver/default.nix:40:
```
   |
40 |     description = "Libmamba based solver for conda";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.conda-libmamba-solver.dist:

got build log for '/nix/store/k8bhaq1smivyq3v9xz8rgq6l0ac0ihpd-python3.12-conda-libmamba-solver-24.7.0-dist' from 'daemon'
When evaluating attribute ‘python312Packages.conda-libmamba-solver.dist’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/conda-libmamba-solver/default.nix:40:
```
   |
40 |     description = "Libmamba based solver for conda";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.conda-libmamba-solver:

got build log for '/nix/store/1ygs7zdxf77czh60s0x2m080lxkh0i1d-python3.12-conda-libmamba-solver-24.7.0' from 'daemon'
When evaluating attribute ‘python312Packages.conda-libmamba-solver’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/conda-libmamba-solver/default.nix:40:
```
   |
40 |     description = "Libmamba based solver for conda";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

rpm-ostree:

warning: EvalError
Cannot evaluate attribute ‘rpm-ostree’ in ‘/nix/store/7izz0k8gilnlz4wii96qkq0rb897r9s1-nixpkgs’.

tdnf:

warning: EvalError
Cannot evaluate attribute ‘tdnf’ in ‘/nix/store/7izz0k8gilnlz4wii96qkq0rb897r9s1-nixpkgs’.

zchunk:

warning: EvalError
Cannot evaluate attribute ‘zchunk’ in ‘/nix/store/7izz0k8gilnlz4wii96qkq0rb897r9s1-nixpkgs’.

I got a hash missmatch:
```
error: build of '/nix/store/gzr399mn4glh7ppsk27dl3jx6p16ppz8-conda-24.7.0.drv' failed: hash mismatch in fixed-output derivation '/nix/…
         specified: sha256-5Zj27rqULUThbLb5lbb4oynAYoqsDa0mTkNH9sLM3VU=
            got:    sha256-rfmPAuGXpCNYSauwSinKeoLujMIOd4YFPDi1u/v3zwg=
┣
```
