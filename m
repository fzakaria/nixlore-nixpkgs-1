From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nak: 0.11.4 -> 0.13.2
Date: Sun, 11 May 2025 20:01:34 +0000
Message-ID: <406050.c2870090626@nixpkgs.nixlore.dev>
In-Reply-To: <406050@nixpkgs.nixlore.dev>
References: <406050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406050#issuecomment-2870090626
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 406050`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14959191123

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-406050-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y4idrqjswj9xaifa3w1qcrsijhlgd4nn-nak-0.13.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-406050-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dyz6fidx9f5315p2jr3c0whijy0ipdh5-nak-0.13.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-406050-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7wl1a8vdbiwnvp5l5khg60r7ih1q2wgb-nak-0.13.2
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- nak

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- nak

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nak

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nak
