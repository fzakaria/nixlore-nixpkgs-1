From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywatchman: 3.0.0 -> 4.0.1
Date: Sat, 31 Oct 2026 01:24:34 +0000
Message-ID: <531630.c6537129568@nixpkgs.nixlore.dev>
In-Reply-To: <531630@nixpkgs.nixlore.dev>
References: <531630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531630#issuecomment-6537129568
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031012434.xbv2QDgHamVy87kxwqokvUbNYGzDZhCFqCDpDKnYEy0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 531630 --eval local`
Commit: [`fb54d4a1ada0ab2dfaa44fadb0f1b6028f92b2bd`](https://github.com/NixOS/nixpkgs/commit/fb54d4a1ada0ab2dfaa44fadb0f1b6028f92b2bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb54d4a1ada0ab2dfaa44fadb0f1b6028f92b2bd..pull/531630/head))
Merge: [`3400b45608bad36b48f4f6ec42836c6e7f8c191f`](https://github.com/NixOS/nixpkgs/commit/3400b45608bad36b48f4f6ec42836c6e7f8c191f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41150729587/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9acknmm13yb28lvzqmpjzah0dy604bp0-python3.13-pywatchman-4.0.0-dist \
  /nix/store/2zs20lqwas46llz1fdyj6a25yslz04ya-python3.13-pywatchman-4.0.0 \
  /nix/store/90yx2mabpafplv66q0n4d6wgnsmgw6kx-python3.14-pywatchman-4.0.0 \
  /nix/store/yrmidmcjg3nk5plkag85hqajqyljrw1z-python3.14-pywatchman-4.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4ll3s216kkp2kk9a9ncfvmfmpj4g046y-python3.13-pywatchman-4.0.0 \
  /nix/store/qk5dcbck9m5hi7ixyin8jpw4hrdlqy4n-python3.13-pywatchman-4.0.0-dist \
  /nix/store/6h2dyb0xswbjljz0hhdfw624aiiah462-python3.14-pywatchman-4.0.0-dist \
  /nix/store/vswdjlf00qjgpl9lyjwj3rxcc1xi5vwf-python3.14-pywatchman-4.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/msy35p64ay4g0m0433rb2xqw7l181zjf-python3.13-pywatchman-4.0.0 \
  /nix/store/cl8facz7a9knmy2z33i8rknfdkk4ggp1-python3.14-pywatchman-4.0.0-dist \
  /nix/store/wpa9s6sg8vj84fkdbhipzddfvklppr98-python3.14-pywatchman-4.0.0 \
  /nix/store/c46y61grfd61czihahcxz42xbj623f05-python3.13-pywatchman-4.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pywatchman
- python313Packages.pywatchman

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pywatchman
- python313Packages.pywatchman

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pywatchman
- python314Packages.pywatchman
