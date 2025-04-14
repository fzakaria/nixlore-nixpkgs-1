From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koto: 0.15.2 -> 0.15.3, refactor
Date: Mon, 14 Apr 2025 16:12:18 +0000
Message-ID: <398599.c2802215561@nixpkgs.nixlore.dev>
In-Reply-To: <398599@nixpkgs.nixlore.dev>
References: <398599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398599#issuecomment-2802215561
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 398599`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14449964065

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-398599-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jig97nvv8jlrgfv3ffdxz5x252pnv5lm-koto-0.15.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-398599-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rp46kddkh6ha50qn33fh7x8qx1bzacbb-koto-0.15.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-398599-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zslgjs88cj0nrxy5rh221syq6f1zgi1k-koto-0.15.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-398599-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0bk9pqrs74x4njww9kbcx5gs42cvcih7-koto-0.15.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- koto

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- koto

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- koto

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- koto
