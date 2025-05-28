From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licensed: 5.0.0 -> 5.0.4
Date: Wed, 28 May 2025 03:53:35 +0000
Message-ID: <411622.c2914822418@nixpkgs.nixlore.dev>
In-Reply-To: <411622@nixpkgs.nixlore.dev>
References: <411622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411622#issuecomment-2914822418
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#411622](https://github.com/NixOS/nixpkgs/pull/411622)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411622`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15291040979

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411622-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ar2npf9bhp9kdznhdzcwq47bgynanhxq-licensed-5.0.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411622-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/idflkd5fqv2a61k22y9lvb295vhdcfm7-licensed-5.0.4
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- licensed

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- licensed
