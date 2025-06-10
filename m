From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magic-wormhole: 0.18.0 -> 0.19.2
Date: Tue, 10 Jun 2025 02:05:30 +0000
Message-ID: <415033.r2911771915@nixpkgs.nixlore.dev>
In-Reply-To: <415033@nixpkgs.nixlore.dev>
References: <415033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415033#pullrequestreview-2911771915
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and works well on x86_64-linux; nixpkgs-review LGTM.

----
## `nixpkgs-review` result for [#415033](https://github.com/NixOS/nixpkgs/pull/415033)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415033 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15548669100

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415033-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sdiqigjv18q3527fmzr2a5v2l3dfx3am-gnome-keysign-1.3.0 \
  /nix/store/nk6ll506k3jfkbfa5w2g1xjzwsrdjg3z-gnome-keysign-1.3.0-dist \
  /nix/store/nzla7pq9sw12aszdbsqaivmnsb2klxgw-python3.12-magic-wormhole-0.19.2 \
  /nix/store/kvc4g8dbzk4v98i5g07cyqb14ysl5078-python3.12-magic-wormhole-0.19.2-dist \
  /nix/store/fc538vn176652y6z3lmgqgn29p6709hp-python3.13-magic-wormhole-0.19.2 \
  /nix/store/m31wr1cf9ccq537fj34dciz9klri4rim-python3.13-magic-wormhole-0.19.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415033-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7fz01whw3fgp5bd5zcpyhzgdmq1fd04w-gnome-keysign-1.3.0 \
  /nix/store/yiww4631ym5mhwx1wnyxyyx8p7m9fa99-gnome-keysign-1.3.0-dist \
  /nix/store/9vis6d8gbvw5dajhd1wql17cr8ikc1hy-python3.12-magic-wormhole-0.19.2 \
  /nix/store/ps8hwkm5l8g2asx6asklnjiw892gc0vv-python3.12-magic-wormhole-0.19.2-dist \
  /nix/store/rmd63bp2xvmkvgkpn2ikr50mi87ic729-python3.13-magic-wormhole-0.19.2 \
  /nix/store/l1i06cmw61im5ggx31m22jph0dn0zksl-python3.13-magic-wormhole-0.19.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-415033-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/v13i8440ndjlxn3a1mg6z2bv437x3mgp-python3.12-magic-wormhole-0.19.2 \
  /nix/store/1h05dwva9fw5a9q4x58pj3zcqry8b5gr-python3.12-magic-wormhole-0.19.2-dist \
  /nix/store/b8ikfs13vag3crkcg2hf9jkgkn086jbp-python3.13-magic-wormhole-0.19.2 \
  /nix/store/pkvp8zrwyq2wbih90ladkwhmr9pwzaj1-python3.13-magic-wormhole-0.19.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-415033-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f2pg9vqfk2f0mi3ykcmi5p63jl8hhnpk-python3.12-magic-wormhole-0.19.2 \
  /nix/store/vrchnsddzz7flm2n0plxm2mbi10dx3j0-python3.12-magic-wormhole-0.19.2-dist \
  /nix/store/66av58ny325r3chj3g8s0fd40dgkrcac-python3.13-magic-wormhole-0.19.2 \
  /nix/store/n8la9rmb3lnqvpihpyl6airwh510qx58-python3.13-magic-wormhole-0.19.2-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 6 packages built:

- gnome-keysign
- gnome-keysign.dist
- magic-wormhole (python312Packages.magic-wormhole)
- magic-wormhole.dist (python312Packages.magic-wormhole.dist)
- python313Packages.magic-wormhole
- python313Packages.magic-wormhole.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 6 packages built:

- gnome-keysign
- gnome-keysign.dist
- magic-wormhole (python312Packages.magic-wormhole)
- magic-wormhole.dist (python312Packages.magic-wormhole.dist)
- python313Packages.magic-wormhole
- python313Packages.magic-wormhole.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- magic-wormhole (python312Packages.magic-wormhole)
- magic-wormhole.dist (python312Packages.magic-wormhole.dist)
- python313Packages.magic-wormhole
- python313Packages.magic-wormhole.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- magic-wormhole (python312Packages.magic-wormhole)
- magic-wormhole.dist (python312Packages.magic-wormhole.dist)
- python313Packages.magic-wormhole
- python313Packages.magic-wormhole.dist

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
