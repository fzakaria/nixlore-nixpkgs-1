From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: add PATH wrapper
Date: Sat, 26 Apr 2025 13:58:34 +0000
Message-ID: <401501.c2832223856@nixpkgs.nixlore.dev>
In-Reply-To: <401501@nixpkgs.nixlore.dev>
References: <401501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401501#issuecomment-2832223856
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 401501`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14681704169

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401501-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7mgcyzjq33aady8fxpdx7d2cv23zpcp8-binwalk-3.1.0 \
  /nix/store/n8l5n1q7hxkjd47f8wq966xgmzaa8hla-diffoscope-293 \
  /nix/store/c9gmdh563rz0phb8z1c4id28lijr8v9m-diffoscope-293-dist \
  /nix/store/nzdmhvk7g0j4mz4ckj4j8hkhs2pw0q47-diffoscope-293-man \
  /nix/store/9whg3459rx5yygxb704ji56mrhvsjrq2-ghidraninja-ghidra-scripts-unstable-2020-10-07
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401501-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/24x1qgi3v2p8s5lw7n8c28cj45diwfrm-binwalk-3.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-401501-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4ds1p8z79imcfyr6sns3r3iyhr3nn72n-binwalk-3.1.0 \
  /nix/store/q22p1dyjjp1rsgkans78mdzjb99xh223-ghidraninja-ghidra-scripts-unstable-2020-10-07
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- binwalk
- diffoscope
- diffoscope.dist
- diffoscope.man
- ghidra-extensions.ghidraninja-ghidra-scripts

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ghidra-extensions.ghidraninja-ghidra-scripts

  :white_check_mark: 1 package built:

- binwalk

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man

  :white_check_mark: 2 packages built:

- binwalk
- ghidra-extensions.ghidraninja-ghidra-scripts

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man

  :white_check_mark: 2 packages built:

- binwalk
- ghidra-extensions.ghidraninja-ghidra-scripts
