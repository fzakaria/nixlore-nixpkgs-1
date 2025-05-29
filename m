From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intelephense: update lockfile and dependencies
Date: Thu, 29 May 2025 19:20:37 +0000
Message-ID: <412156.c2920355948@nixpkgs.nixlore.dev>
In-Reply-To: <412156@nixpkgs.nixlore.dev>
References: <412156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412156#issuecomment-2920355948
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#412156](https://github.com/NixOS/nixpkgs/pull/412156)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 412156`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15331639199

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412156-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cg60baxvxgxf0n86azh1pxd3lxp1d5rh-intelephense-1.14.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412156-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bl282bfdmww7x570vgnyx393cmr8ffj1-intelephense-1.14.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412156-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/igj6d703lbc2a4knv1v7mi676xwkp63q-intelephense-1.14.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412156-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1kdd6spz6bg0jlzm1gx6zalflsbxd9mk-intelephense-1.14.4
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- intelephense

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- intelephense

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- intelephense

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- intelephense
