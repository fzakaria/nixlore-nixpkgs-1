From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-crx3: fix build on darwin
Date: Sun, 23 Mar 2025 15:45:07 +0000
Message-ID: <392419.c2746280641@nixpkgs.nixlore.dev>
In-Reply-To: <392419@nixpkgs.nixlore.dev>
References: <392419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392419#issuecomment-2746280641
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 392419`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14020479765

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-392419-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l5l5kw12yhiadphwr4msb94h35wnnpjq-go-crx3-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-392419-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7mfrzinrnjynlr82w5vvamx7zrfllra6-go-crx3-1.5.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-392419-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mdykpsdz1ny6j22jdhqn3i6yxr47bynh-go-crx3-1.5.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-392419-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yjfkvhmf9kdykmysc11iwhplb3fvgyy6-go-crx3-1.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- go-crx3

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- go-crx3

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- go-crx3

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- go-crx3
