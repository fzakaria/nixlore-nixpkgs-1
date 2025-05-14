From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: set ffmpeg path correctly
Date: Wed, 14 May 2025 13:08:58 +0000
Message-ID: <405279.c2880190271@nixpkgs.nixlore.dev>
In-Reply-To: <405279@nixpkgs.nixlore.dev>
References: <405279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405279#issuecomment-2880190271
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 405279`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15021213375

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-405279-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kr9plmwshfkhsa6253vb2igj137ra294-zipline-4.0.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-405279-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2320kkz8wwsnpsxddfly72qvngais73c-zipline-4.0.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-405279-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m4pavmyd1ja1zz6ly874jn8i78ralw41-zipline-4.0.2
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- zipline

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- zipline

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zipline

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zipline
