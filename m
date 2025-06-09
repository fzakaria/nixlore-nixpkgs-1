From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcpc: 20070122 -> 0.52.1
Date: Mon, 09 Jun 2025 15:50:44 +0000
Message-ID: <415347.c2956195862@nixpkgs.nixlore.dev>
In-Reply-To: <415347@nixpkgs.nixlore.dev>
References: <415347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415347#issuecomment-2956195862
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#415347](https://github.com/NixOS/nixpkgs/pull/415347)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415347 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15538617207

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415347-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jsxn2y6jwfln9cdi7h835zm4a3pkzj6k-xcpc-0.52.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415347-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/na1wjz1839wp54fhqi420fp2x1qsn5h4-xcpc-0.52.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- xcpc

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- xcpc
