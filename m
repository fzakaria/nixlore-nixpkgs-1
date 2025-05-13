From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.guestfs: 1.40.1 -> 1.40.2; mark broken on 3.13
Date: Tue, 13 May 2025 14:33:35 +0000
Message-ID: <406620.c2876775442@nixpkgs.nixlore.dev>
In-Reply-To: <406620@nixpkgs.nixlore.dev>
References: <406620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406620#issuecomment-2876775442
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 406620`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/14999279519

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-406620-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/5bry4mqndwwgd98wbnqkvgzckdq32r1h-diffoscope-295 \
  /nix/store/q8xqv0v9b471m9hfz3fr1q757aywg8xi-diffoscope-295-dist \
  /nix/store/ph88fdvxfqzcvzylk5648ybpbl1dkspb-diffoscope-295-man \
  /nix/store/yqxfpvy1kpd0hk51gdkd0i3fl7cpcv8x-python3.12-guestfs-1.40.2 \
  /nix/store/iz4a2kzpp67yqxkf9cd86z510g56yrv5-python3.12-guestfs-1.40.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-406620-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/xqr6apql5h9isy86j0nd6c1fcmg5qab5-python3.12-guestfs-1.40.2 \
  /nix/store/5jv92cnrgckl4zf7vvihabhzbpc9i476-python3.12-guestfs-1.40.2-dist
```
---
### `x86_64-linux` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.guestfs
- python313Packages.guestfs.dist

  :white_check_mark: 5 packages built:

- diffoscope
- diffoscope.dist
- diffoscope.man
- python312Packages.guestfs
- python312Packages.guestfs.dist

---
### `aarch64-linux` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.guestfs
- python313Packages.guestfs.dist

  :white_check_mark: 2 packages built:

- python312Packages.guestfs
- python312Packages.guestfs.dist
