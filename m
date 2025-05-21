From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt: 2.3.0 -> 2.3.1
Date: Wed, 21 May 2025 12:54:14 +0000
Message-ID: <409400.c2897865158@nixpkgs.nixlore.dev>
In-Reply-To: <409400@nixpkgs.nixlore.dev>
References: <409400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409400#issuecomment-2897865158
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 409400`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15162551233

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409400-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bq3rjzwlg34rpci0ac7l1jb04hyckada-nixfmt-tree \
  /nix/store/8vd1lzypaqpzi54pagr8biqzdcc3kfim-treefmt-2.3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409400-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6g1qanhzcmw4gq5h5c3m9xqxgachfrh9-nixfmt-tree \
  /nix/store/y9khwh2hahdsl33v3qj01wc8kimsa0dy-treefmt-2.3.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-409400-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/72f4v15v2n2vbmz02q1rldxaqkvgfihj-nixfmt-tree \
  /nix/store/zccspvq6plnphhirafvinq3c1ksjv5ny-treefmt-2.3.1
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
