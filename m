From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: 0.5.36 -> 0.5.37
Date: Mon, 28 Apr 2025 19:37:14 +0000
Message-ID: <402505.c2836312569@nixpkgs.nixlore.dev>
In-Reply-To: <402505@nixpkgs.nixlore.dev>
References: <402505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402505#issuecomment-2836312569
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 402505`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14715939597

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-402505-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fxby1zs9844xj42csxd32iqm1j856ldm-unison-code-manager-0.5.37
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-402505-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bqjmkyrzsgx5kpasg364igqjsmgarr0y-unison-code-manager-0.5.37
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unison-ucm

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- unison-ucm

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- unison-ucm
