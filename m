From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ttkbootstrap: 2.0.1 -> 2.2.8
Date: Fri, 23 Oct 2026 13:11:35 +0000
Message-ID: <550000.c6365672736@nixpkgs.nixlore.dev>
In-Reply-To: <550000@nixpkgs.nixlore.dev>
References: <550000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550000#issuecomment-6365672736
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023131135.uFtWuJFQ0Ejt3zk2v3ErSoyLmDV2LbqLEvdq6n0Z3VM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 550000`
Commit: [`79af0ec281b9f8225cb441a3eb7bcec06733e053`](https://github.com/NixOS/nixpkgs/commit/79af0ec281b9f8225cb441a3eb7bcec06733e053) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79af0ec281b9f8225cb441a3eb7bcec06733e053..pull/550000/head))
Merge: [`ed476a9ae0fe190900ab17a9b8bc764c891fd91c`](https://github.com/NixOS/nixpkgs/commit/ed476a9ae0fe190900ab17a9b8bc764c891fd91c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39958496922/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j6dgii78ian58fb18z9j1q6ciyrwbqgg-python3.13-ttkbootstrap-2.2.3 \
  /nix/store/p589172drw0kh8rf68nr4j4qm26wz18h-python3.14-ttkbootstrap-2.2.3-dist \
  /nix/store/1s25bjzbd86vpf82klalqh7zxkly1kv6-ausweiskopie-0.1.4-dist \
  /nix/store/p6qlrri3yrb70qcvbi2c9qc386586pn9-ausweiskopie-0.1.4 \
  /nix/store/cglskd26r7z5pgr020ly7712ihjmjpbv-python3.13-ttkbootstrap-2.2.3-dist \
  /nix/store/wnnmki02xqpagfibv62misiq7l74cnlv-python3.14-ttkbootstrap-2.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jasxz9r6c6y352fpz2zi3f17ivdqpxk0-python3.13-ttkbootstrap-2.2.3-dist \
  /nix/store/7nm2vr67wxhqczqfisk48si1b76mhnli-ausweiskopie-0.1.4 \
  /nix/store/c9ws1s3dj56a26fb8fz92kcfgk0vhq9z-python3.14-ttkbootstrap-2.2.3 \
  /nix/store/i86rcxq40jy4p43x4qkxlkgv46x70s0r-ausweiskopie-0.1.4-dist \
  /nix/store/v84cy8p0snr0walfqvz2bk9gciszwfww-python3.13-ttkbootstrap-2.2.3 \
  /nix/store/a0ashn4kkniiiwpsx9llgbrn9qrsxzl4-python3.14-ttkbootstrap-2.2.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jzd65b0386sxh6ksinw3aqh274qmdb1r-ausweiskopie-0.1.4-dist \
  /nix/store/4qhfivaniv9qki0bf2jl3mqgb9pzxv5r-python3.13-ttkbootstrap-2.2.3 \
  /nix/store/965wykh6idyvhfsw79q8w7wlvm0amv1z-python3.14-ttkbootstrap-2.2.3-dist \
  /nix/store/xc4d6jaw8ymk2cd659jrcw7cgfqsa8gx-ausweiskopie-0.1.4 \
  /nix/store/hhfz7z8ginknkivkl8fz3g4qk0037vkx-python3.13-ttkbootstrap-2.2.3-dist \
  /nix/store/8n5z4kmkxbcxz744hdyiwmzlnkd273p5-python3.14-ttkbootstrap-2.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.ttkbootstrap
- python314Packages.ttkbootstrap
- ausweiskopie

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.ttkbootstrap
- python313Packages.ttkbootstrap
- ausweiskopie

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- ausweiskopie
- python313Packages.ttkbootstrap
- python314Packages.ttkbootstrap
