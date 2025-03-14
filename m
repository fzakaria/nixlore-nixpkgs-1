From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juju: 3.6.3 -> 3.6.4
Date: Fri, 14 Mar 2025 19:18:39 +0000
Message-ID: <389872.c2725556476@nixpkgs.nixlore.dev>
In-Reply-To: <389872@nixpkgs.nixlore.dev>
References: <389872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389872#issuecomment-2725556476
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 389872`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13863592905

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-389872-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7slshhy1l1zasdsbny2pxn5hkzddhmi6-juju-3.6.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-389872-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/a6qarpsmg5kl7pcqwl3z5rd9wvm4sci8-juju-3.6.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-389872-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4g3v9i4jg821p4xqkrppmv2jzwmyx629-juju-3.6.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-389872-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m3hlwl0a3xjrs7hhnjjq8y1vwa5vfapk-juju-3.6.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- juju

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- juju

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- juju

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- juju
