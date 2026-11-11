From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyzx: 0.10.7 -> 0.10.9
Date: Wed, 11 Nov 2026 13:51:03 +0000
Message-ID: <584967.c6797626933@nixpkgs.nixlore.dev>
In-Reply-To: <584967@nixpkgs.nixlore.dev>
References: <584967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584967#issuecomment-6797626933
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111135103.FKDYcMva_5ufLQZw3UyuCuMCUNdT_nbmbiI_OKpTH5M@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584967`
Commit: [`42ddeaa816cb98ac94b59b8f0264f26b75a7d393`](https://github.com/NixOS/nixpkgs/commit/42ddeaa816cb98ac94b59b8f0264f26b75a7d393) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42ddeaa816cb98ac94b59b8f0264f26b75a7d393..pull/584967/head))
Merge: [`83ed14a6e589e7a1d4f5b0f0e9f051532a174a3c`](https://github.com/NixOS/nixpkgs/commit/83ed14a6e589e7a1d4f5b0f0e9f051532a174a3c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43030880338/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g2vx66kxbwvb79h1pxp2awfpsh2i0znf-python3.14-pyzx-0.10.8 \
  /nix/store/rrf2nv9qx6hp2ak876z67hr3xpq36wd5-python3.13-pyzx-0.10.8-dist \
  /nix/store/wx3b114ql1jwvymbl4m2202lzp7q86sl-python3.14-pyzx-0.10.8-dist \
  /nix/store/3g7wblsjg6j6y83gckyza7y2l4m12106-python3.13-pyzx-0.10.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vwny8zwnqqld5rrwigam8czddkl1njfi-python3.13-pyzx-0.10.8-dist \
  /nix/store/v866c56pi43n0sw0xgr8kw97qrr6p637-python3.14-pyzx-0.10.8 \
  /nix/store/9wxfbq187km05xglwp8cja401xqb39a4-python3.13-pyzx-0.10.8 \
  /nix/store/pscv5c0s36vybljgcyh8la4q8qmywd5y-python3.14-pyzx-0.10.8-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d6y7844mwp552is6lqwwf343bpv5sj1n-python3.14-pyzx-0.10.8 \
  /nix/store/1qy4ih190bd1nn0pl07p4wlwnhf9ydm8-python3.13-pyzx-0.10.8 \
  /nix/store/zfnzlpxwh0yyhhn1sn206vah14xgqjy3-python3.13-pyzx-0.10.8-dist \
  /nix/store/aylbysch9f5qamfw0bnf064gfap0sskd-python3.14-pyzx-0.10.8-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pyzx
- python313Packages.pyzx

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pyzx
- python314Packages.pyzx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pyzx
- python314Packages.pyzx
