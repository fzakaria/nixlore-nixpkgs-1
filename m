From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcpelauncher-{client,ui-qt}: 1.2.0-qt6 -> 1.3.0-qt6
Date: Mon, 12 May 2025 21:40:57 +0000
Message-ID: <404963.c2874262447@nixpkgs.nixlore.dev>
In-Reply-To: <404963@nixpkgs.nixlore.dev>
References: <404963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404963#issuecomment-2874262447
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 404963`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14983101891

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-404963-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/a74avh8b7idap56i65q7lczm9s7xdkig-mcpelauncher-client-1.3.0-qt6 \
  /nix/store/pbhi169kyfagghpyxzlalhrzl1fri7q9-mcpelauncher-ui-qt-1.3.0-qt6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-404963-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3p6gmhmf0dqmhv13f6rmnvdq81al0a8d-mcpelauncher-client-1.3.0-qt6 \
  /nix/store/7a6vxy6b6ssxpm1r8mp6d441cask1fg2-mcpelauncher-ui-qt-1.3.0-qt6
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- mcpelauncher-client
- mcpelauncher-ui-qt

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- mcpelauncher-client
- mcpelauncher-ui-qt
