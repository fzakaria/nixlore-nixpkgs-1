From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt: 2.2.1 -> 2.3.0
Date: Fri, 16 May 2025 14:31:14 +0000
Message-ID: <407639.c2886893263@nixpkgs.nixlore.dev>
In-Reply-To: <407639@nixpkgs.nixlore.dev>
References: <407639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407639#issuecomment-2886893263
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 407639`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15070763501

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-407639-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jkv4bcj85fbwf52lr5p8pr5aa4jad6kc-nixfmt-tree \
  /nix/store/a2sn22lnvfgq6fs8116d10dwlg2qaa7c-treefmt-2.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-407639-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6hggwrwqhl4lw3m4mpncg9rd6misl8sx-nixfmt-tree \
  /nix/store/a5sbgiksihk2a2366xmly9bny7jys6if-treefmt-2.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-407639-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/valx7xlfzf9xd0rsbd5b7y4yfhvqga3l-nixfmt-tree \
  /nix/store/m9khr1aj3ibl82nc2xqapjw8r6yw42bj-treefmt-2.3.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- nixfmt-tree
- treefmt

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- nixfmt-tree
- treefmt

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- nixfmt-tree
- treefmt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- nixfmt-tree
- treefmt
