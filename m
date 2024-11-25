From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-{explorer,httpd}: 0.17.0 -> 0.17.1
Date: Mon, 25 Nov 2024 16:47:40 +0000
Message-ID: <358720.c2498531107@nixpkgs.nixlore.dev>
In-Reply-To: <358720@nixpkgs.nixlore.dev>
References: <358720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358720#issuecomment-2498531107
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

## `nixpkgs-review` result

:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

radicle-explorer:

got build log for '/nix/store/l2q7ipj2nnjixdqkk7n35qc9a9s8n6cs-radicle-explorer-0.17.1' from 'daemon'
When evaluating attribute ‘radicle-explorer’:
warning: unclear-gpl
`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/by-name/ra/radicle-explorer/package.nix:113:9:
```
    |
113 |         license = lib.licenses.gpl3;
    |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

radicle-explorer:

got build log for '/nix/store/l2q7ipj2nnjixdqkk7n35qc9a9s8n6cs-radicle-explorer-0.17.1' from 'daemon'
When evaluating attribute ‘radicle-explorer’:
warning: unclear-gpl
`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/by-name/ra/radicle-explorer/package.nix:113:9:
```
    |
113 |         license = lib.licenses.gpl3;
    |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

radicle-httpd:

got build log for '/nix/store/wrs6s77naca0r8lwvn58yz8nm0nwdnvf-radicle-httpd-0.17.1' from 'daemon'
When evaluating attribute ‘radicle-httpd’:
warning: environment-variables-go-to-env
Environment variable `PKG_CONFIG_ALLOW_CROSS` should be moved to `env` attribute rather than being passed directly to ‘stdenv.mkDerivation’.

Near pkgs/build-support/rust/build-rust-package/default.nix:150:3:
```
    |
150 |   PKG_CONFIG_ALLOW_CROSS =
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/environment-variables-go-to-env.md

radicle-httpd:

got build log for '/nix/store/wrs6s77naca0r8lwvn58yz8nm0nwdnvf-radicle-httpd-0.17.1' from 'daemon'
When evaluating attribute ‘radicle-httpd’:
warning: environment-variables-go-to-env
Environment variable `PKG_CONFIG_ALLOW_CROSS` should be moved to `env` attribute rather than being passed directly to ‘stdenv.mkDerivation’.

Near pkgs/build-support/rust/build-rust-package/default.nix:150:3:
```
    |
150 |   PKG_CONFIG_ALLOW_CROSS =
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/environment-variables-go-to-env.md
