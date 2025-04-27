From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prometheus/alertmanager-ntfy: init module
Date: Sun, 27 Apr 2025 22:53:52 +0000
Message-ID: <402291.c2833678758@nixpkgs.nixlore.dev>
In-Reply-To: <402291@nixpkgs.nixlore.dev>
References: <402291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402291#issuecomment-2833678758
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 402291`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14696809237

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-402291-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/am1zi0jqfplmlj9yhr9rdyja1jc40f2g-alertmanager-ntfy-0-unstable-2025-02-24
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-402291-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i78ppxfy9fi8i3lcszhq1ir3ysidnfs2-alertmanager-ntfy-0-unstable-2025-02-24
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-402291-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w5zb78973d6c22192fj7pxaza5ydxmkl-alertmanager-ntfy-0-unstable-2025-02-24
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- alertmanager-ntfy

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- alertmanager-ntfy

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- alertmanager-ntfy

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- alertmanager-ntfy
