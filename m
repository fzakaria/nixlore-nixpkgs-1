From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimlangserver: 1.10.0 -> 1.10.2
Date: Sun, 30 Mar 2025 16:30:33 +0000
Message-ID: <394646.c2764636907@nixpkgs.nixlore.dev>
In-Reply-To: <394646@nixpkgs.nixlore.dev>
References: <394646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394646#issuecomment-2764636907
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 394646`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14157871269

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394646-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/83g3s68xcdj4jwwa101k0drcrispqnp7-nimlangserver-1.10.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394646-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7cz8qp0jhvh4s6ba0xnka1py6mw62w42-nimlangserver-1.10.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-394646-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z66scq5cgialzi4yqw0d6clmmx6i3i4a-nimlangserver-1.10.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-394646-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/79z8p8kcxgiv5crx791zil2mlwxrk2mz-nimlangserver-1.10.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nimlangserver

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nimlangserver

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- nimlangserver

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- nimlangserver
