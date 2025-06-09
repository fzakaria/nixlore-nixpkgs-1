From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoverdm: 0.20-8 -> 0.20-9
Date: Mon, 09 Jun 2025 19:13:57 +0000
Message-ID: <415381.c2956730721@nixpkgs.nixlore.dev>
In-Reply-To: <415381@nixpkgs.nixlore.dev>
References: <415381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415381#issuecomment-2956730721
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#415381](https://github.com/NixOS/nixpkgs/pull/415381)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415381 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15542470109

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415381-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9290jlvhx3hj90am6d17f593zvk4zkyk-recoverdm-0.20-9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415381-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3wbyb4hg2k39mbdk7h22fkb7mard2z4s-recoverdm-0.20-9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-415381-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/614hc91blxf24v4irg9ga9wzr5ydx1qy-recoverdm-0.20-9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-415381-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4k0gif43l8lr6j312d6ls0v3rf9ncw0d-recoverdm-0.20-9
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- recoverdm

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- recoverdm

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- recoverdm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- recoverdm
