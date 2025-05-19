From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uiua: 0.15.1 -> 0.16.0
Date: Mon, 19 May 2025 16:37:23 +0000
Message-ID: <408771.c2891641680@nixpkgs.nixlore.dev>
In-Reply-To: <408771@nixpkgs.nixlore.dev>
References: <408771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408771#issuecomment-2891641680
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 408771`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15117893476

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-408771-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dvsjgzl7ndg7pi733b1j3i4yxdjfs4h1-uiua-0.16.0 \
  /nix/store/wv85v3nvj5vzxiv99f2lxvyn7m4qbqni-uiua386-0.16.0 \
  /nix/store/ipxx0acnjcyz2if5qlwll06ypf5mk2z3-vscode-extension-uiua-lang-uiua-vscode-0.0.64
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-408771-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pnn0n7c3yvpk17i9zs1i5iqc9l0fhh07-uiua-0.16.0 \
  /nix/store/0l1qmk7am0s7qxiy856b71430zj2lxbh-uiua386-0.16.0 \
  /nix/store/jaaswfgpg6iv5848bzd44fy5b41khbnm-vscode-extension-uiua-lang-uiua-vscode-0.0.64
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-408771-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/061qjqykib2y89h1bp8cb0xp4v527h0g-uiua-0.16.0 \
  /nix/store/a9qilc90qs9k3dl6r26pp8z2bgv7m635-uiua386-0.16.0 \
  /nix/store/cd7f2n5nr69x9is9djy47rkxlcclip2b-vscode-extension-uiua-lang-uiua-vscode-0.0.64
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua386
- vscode-extensions.uiua-lang.uiua-vscode

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua386
- vscode-extensions.uiua-lang.uiua-vscode

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua386
- vscode-extensions.uiua-lang.uiua-vscode

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua386
- vscode-extensions.uiua-lang.uiua-vscode
