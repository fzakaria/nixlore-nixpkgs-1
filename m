From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laze: init at 0.1.35
Date: Thu, 15 May 2025 17:07:04 +0000
Message-ID: <407088.c2884515811@nixpkgs.nixlore.dev>
In-Reply-To: <407088@nixpkgs.nixlore.dev>
References: <407088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407088#issuecomment-2884515811
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 407088`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15050755774

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-407088-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3103yzhqnhl769wm51vyhwad9kpi7lng-laze-0.1.35
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-407088-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/42schs8l5a6bysfkfc947gpvhrb6jiwx-laze-0.1.35
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-407088-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d81ad2989ss998v4hyc5z03fl5v5qbli-laze-0.1.35
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- laze

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- laze

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- laze

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- laze
