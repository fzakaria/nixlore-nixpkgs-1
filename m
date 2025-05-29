From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-triage: 1.23.1 -> 1.44.5
Date: Thu, 29 May 2025 17:26:50 +0000
Message-ID: <412133.c2920082475@nixpkgs.nixlore.dev>
In-Reply-To: <412133@nixpkgs.nixlore.dev>
References: <412133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412133#issuecomment-2920082475
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#412133](https://github.com/NixOS/nixpkgs/pull/412133)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 412133`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15329510585

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412133-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yxq1g2hk8pjq8bwq0hrfr1sdlz0z120w-gitlab-triage-1.44.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412133-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wq5msr7njyyx2zcfrfszcww83lkd52hr-gitlab-triage-1.44.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412133-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8wr4z37xiq51n51bjk26i9b335fvzrjl-gitlab-triage-1.44.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412133-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zinsir3z8mjjafkbm9rcf1ayvb5k9w3g-gitlab-triage-1.44.5
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- gitlab-triage

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- gitlab-triage

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitlab-triage

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitlab-triage
