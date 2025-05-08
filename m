From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.16.0-dev.1 -> 0.16.0-dev.2
Date: Thu, 08 May 2025 13:56:44 +0000
Message-ID: <405247.c2863170195@nixpkgs.nixlore.dev>
In-Reply-To: <405247@nixpkgs.nixlore.dev>
References: <405247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405247#issuecomment-2863170195
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 405247`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14907609252

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-405247-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l1xkmijgmgxncycjpwwj49v4p7ah2bcn-uiua-0.16.0-dev.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-405247-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cgb0p95w3w2q6hdjfd2xnb1kv4y0hrlb-uiua-0.16.0-dev.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-405247-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8bmxsp8pifiy6yr1a68a4nqrxgxdiimv-uiua-0.16.0-dev.2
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
