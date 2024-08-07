From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update pyside2/shiboken2 and sip4 to Python 3.12
Date: Wed, 07 Aug 2024 19:22:54 +0000
Message-ID: <327976.c2274189142@nixpkgs.nixlore.dev>
In-Reply-To: <327976@nixpkgs.nixlore.dev>
References: <327976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327976#issuecomment-2274189142
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 327976` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

23 packages marked as broken and skipped:

- frescobaldi
- frescobaldi.dist
- napari
- napari.dist
- patray
- patray.dist
- python311Packages.magicgui
- python311Packages.magicgui.dist
- python311Packages.napari
- python311Packages.napari-npe2
- python311Packages.napari-npe2.dist
- python311Packages.napari.dist
- python311Packages.pyside2
- python312Packages.magicgui
- python312Packages.magicgui.dist
- python312Packages.napari
- python312Packages.napari-npe2
- python312Packages.napari-npe2.dist
- python312Packages.napari.dist
- python312Packages.pyside2
- rcu
- sl1-to-photon
- sl1-to-photon.dist

  1 package failed to build and already failed to build on hydra master:

- python312Packages.libsavitar: plain log <https://termbin.com/6k4v>

3 packages built:

- python311Packages.libsavitar
- python311Packages.sip4
- python312Packages.sip4

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python311Packages.libsavitar:

got build log for '/nix/store/5j06q6dfzv07jiqadbhyiq9ln3rlmnsf-python3.11-libsavitar-4.12.0' from 'daemon'
When evaluating attribute ‘python311Packages.libsavitar’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/libsavitar/default.nix:34:
```
   |
34 |     description = "C++ implementation of 3mf loading with SIP python bindings";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.libsavitar:

warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/libsavitar/default.nix:34:
```
   |
34 |     description = "C++ implementation of 3mf loading with SIP python bindings";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
