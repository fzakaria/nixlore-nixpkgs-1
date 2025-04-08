From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ggh: init at 0.1.4
Date: Tue, 08 Apr 2025 13:39:28 +0000
Message-ID: <397074.c2786477026@nixpkgs.nixlore.dev>
In-Reply-To: <397074@nixpkgs.nixlore.dev>
References: <397074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397074#issuecomment-2786477026
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 397074`

Logs: https://github.com/ilarvne/nixpkgs-review-gha/actions/runs/14334915709

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-397074-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/624a5a82v9gd29jzix6ca8rfjqfl1k0s-ggh-0.1.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-397074-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/njksiw34fxbaajqaqrkv38n8l5p51x2r-ggh-0.1.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-397074-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/nhjg3lyrv4k56prrd5szmigrd2g1q8qv-ggh-0.1.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-397074-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/mxw9v0fqm9bwhkj05wy3vp93qm586d1l-ggh-0.1.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ggh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ggh

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- ggh

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- ggh
