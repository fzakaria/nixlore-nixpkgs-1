From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uiua: 0.15.0 -> 0.15.1
Date: Mon, 07 Apr 2025 15:09:13 +0000
Message-ID: <396835.c2783673735@nixpkgs.nixlore.dev>
In-Reply-To: <396835@nixpkgs.nixlore.dev>
References: <396835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396835#issuecomment-2783673735
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 396835`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14312352483

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-396835-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/50rg28f7n1d4k0mw0j34kcylkjc4ik1v-uiua-0.15.1 \
  /nix/store/ibaxx0p90r1w64fhc422nrvyj0b3xi1a-uiua386-0.15.1 \
  /nix/store/zs7g5pw0lyfh9w4c6fln2ljwb3pwn9f3-vscode-extension-uiua-lang-uiua-vscode-0.0.63
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-396835-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jcz6ndsrs0yjfbga7alv7vs791zbga5k-uiua-0.15.1 \
  /nix/store/p3ncw16525yxvlz5nlq50351ij6vzvkj-uiua386-0.15.1 \
  /nix/store/ybdb4nsa68cabjr2wi0h9alwffgi8ccf-vscode-extension-uiua-lang-uiua-vscode-0.0.63
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-396835-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q5y44qw4f6s44jhlzqcpdzj6h1aqx8nd-uiua-0.15.1 \
  /nix/store/cyi0hs4qpbscv41vsif6xjjs47mrzgqx-uiua386-0.15.1 \
  /nix/store/pkv6jnnfi6z7c8fh7f1j96i3xx8vghkl-vscode-extension-uiua-lang-uiua-vscode-0.0.63
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-396835-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9dhavrp1dnzfz6dykmrn9calyl01m6cc-uiua-0.15.1 \
  /nix/store/l9zf274lpc1pzdfp866s0qbpnrj9xhkq-uiua386-0.15.1 \
  /nix/store/93z46dg9nx1idrsykwf3i43mm768w303-vscode-extension-uiua-lang-uiua-vscode-0.0.63
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua386
- vscode-extensions.uiua-lang.uiua-vscode

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua386
- vscode-extensions.uiua-lang.uiua-vscode

---
### `x86_64-darwin`

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua386
- vscode-extensions.uiua-lang.uiua-vscode

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua386
- vscode-extensions.uiua-lang.uiua-vscode
