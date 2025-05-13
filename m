From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2025.4.11 -> 2025.5.3
Date: Tue, 13 May 2025 15:07:23 +0000
Message-ID: <406493.c2876910709@nixpkgs.nixlore.dev>
In-Reply-To: <406493@nixpkgs.nixlore.dev>
References: <406493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406493#issuecomment-2876910709
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 406493`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14999639794

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-406493-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zbr9hwwfvl9am3jp3sjaar8kc1a1b681-mise-2025.5.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-406493-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p4bk55djnd16xyhkbfp9fxh2866cyfk6-mise-2025.5.3
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- mise

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- mise

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mise

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mise
