From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird-ui: 0.40.0 -> 0.43.0
Date: Mon, 28 Apr 2025 13:50:28 +0000
Message-ID: <399601.c2835316879@nixpkgs.nixlore.dev>
In-Reply-To: <399601@nixpkgs.nixlore.dev>
References: <399601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399601#issuecomment-2835316879
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 399601`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14708887958

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-399601-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k9qvkdhx1fcg5lvjqsz3qgv4rmdhc7g3-netbird-0.43.0 \
  /nix/store/659crrack08d6n1vxldp4g69hqlsmyy2-netbird-0.43.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-399601-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/aq4kllpganm6m1qxlddq4mssscq57sqr-netbird-0.43.0 \
  /nix/store/6sczfwjhkplj4kna349nd72zd58lkihd-netbird-0.43.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-399601-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x85ax7pvmcsp55qaqdsbc9jmna7qd552-netbird-0.43.0 \
  /nix/store/cnar987367a315bwz7pqh8bn2f6fnxnw-netbird-0.43.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- netbird
- netbird-ui

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- netbird
- netbird-ui

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- netbird
- netbird-ui

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- netbird
- netbird-ui
