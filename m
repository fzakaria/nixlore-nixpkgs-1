From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glance: 0.7.9 -> 0.7.12
Date: Mon, 14 Apr 2025 15:42:48 +0000
Message-ID: <398595.c2802138681@nixpkgs.nixlore.dev>
In-Reply-To: <398595@nixpkgs.nixlore.dev>
References: <398595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398595#issuecomment-2802138681
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 398595`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14449681903

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-398595-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sbfcakq9m50ccy01zl41yfkqjwa7gj4k-glance-0.7.12
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-398595-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j4p0vx16dqp3vnzv87mi08qd1z5y3x26-glance-0.7.12
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-398595-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k2zmy4g3jzijflmfjcmjfv65b62pysvp-glance-0.7.12
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-398595-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xff09c5si8cqznjmplczk03fnqmx6720-glance-0.7.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- glance

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- glance

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- glance

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- glance
