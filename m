From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-cli: init at 4.2.0
Date: Wed, 12 Mar 2025 11:10:50 +0000
Message-ID: <389184.c2717507410@nixpkgs.nixlore.dev>
In-Reply-To: <389184@nixpkgs.nixlore.dev>
References: <389184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389184#issuecomment-2717507410
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 389184`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13809832131

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-389184-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lxqvxcamz67w1qiwcfmivxysfrc8g677-cloudflare-cli-4.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-389184-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g5s9hjpv8mi6i3r7vyvk2y5lpmh1wczz-cloudflare-cli-4.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-389184-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ghmj12q90araw02j6kpay7ycqfhjgbj5-cloudflare-cli-4.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-389184-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5fzwf4an8bxmwhbw6czkrwqqmddp5ghg-cloudflare-cli-4.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cloudflare-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cloudflare-cli

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- cloudflare-cli

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- cloudflare-cli
