From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.14.1 -> 0.15.0-dev.1
Date: Wed, 12 Feb 2025 21:02:55 +0000
Message-ID: <381113.c2654837844@nixpkgs.nixlore.dev>
In-Reply-To: <381113@nixpkgs.nixlore.dev>
References: <381113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381113#issuecomment-2654837844
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 381113`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13294548946

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-381113-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yn9fcfh9ddx2addpr15vdg50qw1al3xv-uiua-0.15.0-dev.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-381113-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vy8l9mg9c7z5ixp8yqawsyxjw5gyfbrz-uiua-0.15.0-dev.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-381113-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sxqgyy7i469aidci166p51aqj2w5pr6z-uiua-0.15.0-dev.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-381113-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w5xb0sx3k6mw6sd6j2k9v3and6qnkza0-uiua-0.15.0-dev.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- uiua-unstable
