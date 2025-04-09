From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clorinde: 0.14.2 -> 0.14.3
Date: Wed, 09 Apr 2025 11:32:25 +0000
Message-ID: <397273.c2789376397@nixpkgs.nixlore.dev>
In-Reply-To: <397273@nixpkgs.nixlore.dev>
References: <397273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397273#issuecomment-2789376397
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 397273`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14355936724

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-397273-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/77ng7wdnpivkkfkgmziwqyhhm6r18fcd-clorinde-0.14.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-397273-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/54h0yw9k0iaiqb39sbpnxyds9ais9msn-clorinde-0.14.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-397273-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1qzj2l1rmdg5r60b1ihz1cssidk8a883-clorinde-0.14.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-397273-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v2918yg7rzhlivshg0q8hfnznb7j6yga-clorinde-0.14.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clorinde

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- clorinde
