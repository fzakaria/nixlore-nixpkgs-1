From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 7.8.0 -> 7.9.0
Date: Sun, 21 Apr 2024 11:11:02 +0000
Message-ID: <305518.c2068005825@nixpkgs.nixlore.dev>
In-Reply-To: <305518@nixpkgs.nixlore.dev>
References: <305518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305518#issuecomment-2068005825
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 305518` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

17 packages built:

- calibre
- home-assistant-component-tests.abode
- python311Packages.jaraco-abode
- python311Packages.jaraco-abode.dist
- python311Packages.jaraco-net
- python311Packages.jaraco-net.dist
- python311Packages.mechanize
- python311Packages.mechanize.dist
- python311Packages.weboob
- python311Packages.weboob.dist
- python312Packages.jaraco-abode
- python312Packages.jaraco-abode.dist
- python312Packages.jaraco-net
- python312Packages.jaraco-net.dist
- python312Packages.mechanize
- python312Packages.mechanize.dist
- unbook

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python311Packages.mechanize.dist:

got build log for '/nix/store/d9gxs0bcm1chirkaqb6zxw02zcj0fnv1-python3.11-mechanize-0.4.9-dist' from 'daemon'
When evaluating attribute ‘python311Packages.mechanize.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/mechanize/default.nix:58:5:
```
   |
58 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.mechanize:

got build log for '/nix/store/k0rj1msmzlcg6v56s0gsw69ryinv9np2-python3.11-mechanize-0.4.9' from 'daemon'
When evaluating attribute ‘python311Packages.mechanize’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/mechanize/default.nix:58:5:
```
   |
58 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.weboob.dist:

got build log for '/nix/store/ckwn7qzrb2pqarhmhsv3j3nc1aza5pdx-python3.11-weboob-2.0-dist' from 'daemon'
When evaluating attribute ‘python311Packages.weboob.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/weboob/default.nix:95:5:
```
   |
95 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/weboob/default.nix:19:3:
```
   |
19 | , pytestCheckHook
   |   ^
```
python311Packages.weboob:

got build log for '/nix/store/9zz7v1plfkdzwbwnvl36yzcgh9c0psql-python3.11-weboob-2.0' from 'daemon'
When evaluating attribute ‘python311Packages.weboob’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/weboob/default.nix:95:5:
```
   |
95 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/weboob/default.nix:19:3:
```
   |
19 | , pytestCheckHook
   |   ^
```
python312Packages.mechanize.dist:

got build log for '/nix/store/c85nlws236bdmlsbzkd5bdp3pw3cld3p-python3.12-mechanize-0.4.9-dist' from 'daemon'
When evaluating attribute ‘python312Packages.mechanize.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/mechanize/default.nix:58:5:
```
   |
58 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.mechanize:

got build log for '/nix/store/s4559kwxpdqaglh4w46fmkr4q1n5mzk1-python3.12-mechanize-0.4.9' from 'daemon'
When evaluating attribute ‘python312Packages.mechanize’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/mechanize/default.nix:58:5:
```
   |
58 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

unbook:

got build log for '/nix/store/yyxyp64v5yyg7ircbf1sbndpxma4vjvw-unbook-0.8.2' from 'daemon'
When evaluating attribute ‘unbook’:
warning: environment-variables-go-to-env
Environment variable `PKG_CONFIG_ALLOW_CROSS` should be moved to `env` attribute rather than being passed directly to ‘stdenv.mkDerivation’.

Near pkgs/build-support/rust/build-rust-package/default.nix:135:3:
```
    |
135 |   PKG_CONFIG_ALLOW_CROSS =
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/environment-variables-go-to-env.md
