From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termshot: 0.4.1 -> 0.5.0
Date: Tue, 08 Apr 2025 21:40:20 +0000
Message-ID: <397222.c2787725334@nixpkgs.nixlore.dev>
In-Reply-To: <397222@nixpkgs.nixlore.dev>
References: <397222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397222#issuecomment-2787725334
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 397222`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14343994803

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-397222-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y0kpivd0zzl8najbrc9zyfb77fqqk0xg-termshot-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-397222-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rwvh72hxsgj5i6szlxqfdliaw1lpsifl-termshot-0.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-397222-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3262cjqxk3avj66s1zb1rhk4h550y6fk-termshot-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-397222-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m2rvcm4b874jvr9c5yis5pmzfd150zdg-termshot-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- termshot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- termshot

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- termshot

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- termshot
