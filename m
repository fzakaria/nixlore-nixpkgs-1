From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clorinde: 0.15.0 -> 0.15.1
Date: Tue, 27 May 2025 16:28:03 +0000
Message-ID: <411454.c2913225360@nixpkgs.nixlore.dev>
In-Reply-To: <411454@nixpkgs.nixlore.dev>
References: <411454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411454#issuecomment-2913225360
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411454`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15280303072

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411454-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qi24wh6fq8zcszmq8f34jvir5h18h7ax-clorinde-0.15.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411454-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kkylvlbxb1wgichznrv46hk9vjj36sm4-clorinde-0.15.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411454-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mqwfkn65dsmq2c2vkc8jlmnakajajmcc-clorinde-0.15.1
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
