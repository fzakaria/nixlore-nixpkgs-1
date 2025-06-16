From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.16.2 -> 0.17.0-dev.1
Date: Mon, 16 Jun 2025 23:01:16 +0000
Message-ID: <417376.c2978426845@nixpkgs.nixlore.dev>
In-Reply-To: <417376@nixpkgs.nixlore.dev>
References: <417376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417376#issuecomment-2978426845
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 417376`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15693451034

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-417376-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/a3bgpxjhp6ic5b7ksyhfg60x3c78zkp4-uiua-0.17.0-dev.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-417376-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hmbp79bval3lcg6nf1rzmbfvmgvlcxgc-uiua-0.17.0-dev.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-417376-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n9s0rb3kw8rspry5af2s4dhx58lhil0d-uiua-0.17.0-dev.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- uiua-unstable
