From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgadmin: 8.1 -> 8.2, python3Packages.webauthn 1.11.1 -> 2.0.0, python3Packages.flask-security-too: fix pydantic issue
Date: Sat, 13 Jan 2024 10:00:02 +0000
Message-ID: <280556.c1890400317@nixpkgs.nixlore.dev>
In-Reply-To: <280556@nixpkgs.nixlore.dev>
References: <280556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280556#issuecomment-1890400317
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 280556` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package blacklisted:

- nixos-install-tools

  2 packages failed to build and are new build failures:

- irrd: log was empty
- irrd.dist: log was empty

10 packages built:

- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python311Packages.flask-security-too
- python311Packages.flask-security-too.dist
- python311Packages.webauthn
- python311Packages.webauthn.dist
- python312Packages.webauthn
- python312Packages.webauthn.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python311Packages.webauthn.dist:

error: build log of '/nix/store/65wn121xx63bk5d00f3v2bp42zjml60m-python3.11-webauthn-2.0.0-dist' is not available
When evaluating attribute ‘python311Packages.webauthn.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/webauthn/default.nix:49:5:
```
   |
49 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.webauthn:

error: build log of '/nix/store/mnf64a1fx5qmd1n4s3lz6m1z9byraic1-python3.11-webauthn-2.0.0' is not available
When evaluating attribute ‘python311Packages.webauthn’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/webauthn/default.nix:49:5:
```
   |
49 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.webauthn.dist:

error: build log of '/nix/store/6ccpz5hjcq54ac1w4wvfwmvfmlnyrwzb-python3.12-webauthn-2.0.0-dist' is not available
When evaluating attribute ‘python312Packages.webauthn.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/webauthn/default.nix:49:5:
```
   |
49 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.webauthn:

error: build log of '/nix/store/kyzm0skh9dr1860fj3mnpd18fca3n944-python3.12-webauthn-2.0.0' is not available
When evaluating attribute ‘python312Packages.webauthn’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/webauthn/default.nix:49:5:
```
   |
49 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
