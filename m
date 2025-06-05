From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] clorinde: 0.15.2 -> 0.16.0
Date: Thu, 05 Jun 2025 10:20:51 +0000
Message-ID: <414189.c2943614283@nixpkgs.nixlore.dev>
In-Reply-To: <414189@nixpkgs.nixlore.dev>
References: <414189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414189#issuecomment-2943614283
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414189`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15464391035

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414189-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b2p0h649x3acavjswq5c211xp811skgi-clorinde-0.16.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414189-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m3w2pk0lxsnhw3k9m681341b1gairql9-clorinde-0.16.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-414189-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5rv490jw07ymqqsqmb66a47n50yy2xdz-clorinde-0.16.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- clorinde

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clorinde
