From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniserve: 0.29.0 -> 0.31.0
Date: Thu, 26 Jun 2025 13:47:10 +0000
Message-ID: <420189.c3008564710@nixpkgs.nixlore.dev>
In-Reply-To: <420189@nixpkgs.nixlore.dev>
References: <420189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420189#issuecomment-3008564710
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420189`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15902322508

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-420189-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sgmspdjw2hm4sj3pphbd5p0cnppsaq91-miniserve-0.30.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-420189-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/55zs2j8ik02hrvrcmj46ywv4md3h3vxg-miniserve-0.30.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-420189-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hna826j7cfh0gi6nwnd2npvllx4vzq19-miniserve-0.30.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- miniserve

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- miniserve

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- miniserve

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- miniserve
