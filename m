From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkdialog: 0.8.3 -> 0.8.5e
Date: Sat, 07 Jun 2025 15:25:02 +0000
Message-ID: <414676.c2952656510@nixpkgs.nixlore.dev>
In-Reply-To: <414676@nixpkgs.nixlore.dev>
References: <414676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414676#issuecomment-2952656510
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also builds on aarch64-linux.

---

## `nixpkgs-review` result for [#414676](https://github.com/NixOS/nixpkgs/pull/414676)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414676 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15509146043

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414676-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4hvz20mmrgw32s4yph1ac9pl21idxpm0-gtkdialog-0.8.5e
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414676-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l7sdkgxjw8kn8qwfib19kgmrqb4fx58c-gtkdialog-0.8.5e
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- gtkdialog

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- gtkdialog
