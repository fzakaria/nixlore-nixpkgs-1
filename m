From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: 25.01.1 -> 25.07
Date: Tue, 15 Jul 2025 22:37:10 +0000
Message-ID: <425545.c3075959025@nixpkgs.nixlore.dev>
In-Reply-To: <425545@nixpkgs.nixlore.dev>
References: <425545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425545#issuecomment-3075959025
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425545`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16305166679

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-425545-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rr47lblwjhj3shb27ca8sygv65cj52ff-evil-helix-20250601 \
  /nix/store/8dk8xw6f0k1zl0mp9qv78fw99sb6hf3m-helix-25.07
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-425545-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y6315rqs5yb2ynikd83znvx5a4y263is-evil-helix-20250601 \
  /nix/store/lxdifiqh63l2l881ypxn0aywk5rv6xc7-helix-25.07
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-425545-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4753nimx8rfbwnb73hz9kafh66mvcxkr-evil-helix-20250601 \
  /nix/store/jczz0xvs1x6wpl9y5zcnd58ifgb62gga-helix-25.07
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- evil-helix
- helix

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- evil-helix
- helix

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- evil-helix
- helix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- evil-helix
- helix
