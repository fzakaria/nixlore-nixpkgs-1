From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] play: init at 0.3.5
Date: Tue, 28 Jan 2025 08:56:29 +0000
Message-ID: <377500.c2618334879@nixpkgs.nixlore.dev>
In-Reply-To: <377500@nixpkgs.nixlore.dev>
References: <377500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377500#issuecomment-2618334879
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 377500`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13006763099

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377500-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x6vwb92fh54rkcfrizalbb9jnbx78jqp-play-0.3.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377500-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i0g2yy4v45nyyh7m1avj0kbvk6yz8cpk-play-0.3.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377500-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4dgdyliihxjqxz1babq97p7mn26xcj6z-play-0.3.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377500-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gvv7ncax7giy0wbbpszlw2wxsha5ikyf-play-0.3.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- play

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- play

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- play

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- play
