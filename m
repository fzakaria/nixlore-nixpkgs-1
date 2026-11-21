From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty-themes: 0-unstable-2026-11-05 -> 0-unstable-2026-12-11
Date: Sat, 21 Nov 2026 23:31:59 +0000
Message-ID: <591126.c7070935167@nixpkgs.nixlore.dev>
In-Reply-To: <591126@nixpkgs.nixlore.dev>
References: <591126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591126#issuecomment-7070935167
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121233159.wnmhpuDAB0h_xLDLsID1ra_oJSw2Ow8x8Teq6X2blsI@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591126`
Commit: [`2952ff20aa46441464d66d34e96f36b0b30e2192`](https://github.com/NixOS/nixpkgs/commit/2952ff20aa46441464d66d34e96f36b0b30e2192) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2952ff20aa46441464d66d34e96f36b0b30e2192..pull/591126/head))
Merge: [`9db89692bfb2dd73a64df39849b747f409476b55`](https://github.com/NixOS/nixpkgs/commit/9db89692bfb2dd73a64df39849b747f409476b55)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44960991588/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6svp9xgzl6sfls4s8iir2sfvhcx70mxy-kitty-themes-0-unstable-2026-11-14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ir0lcb5ipsfnsb29v49ndnb45w6v7zvk-kitty-themes-0-unstable-2026-11-14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fkzm4vah30n2a27g5vz16iyp8q9dih1q-kitty-themes-0-unstable-2026-11-14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kitty-themes

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kitty-themes

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kitty-themes
