From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabiew: fix hash
Date: Thu, 01 May 2025 00:19:21 +0000
Message-ID: <402547.c2843782209@nixpkgs.nixlore.dev>
In-Reply-To: <402547@nixpkgs.nixlore.dev>
References: <402547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402547#issuecomment-2843782209
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 402547`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14766524636

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-402547-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w8ljygmk2ymdmkam3s7pbp4pg9fn8m4g-tabiew-0.9.0 \
  /nix/store/hbjliv00h7hngy3b3ys24z4z3xxfvq3w-tabiew-0.9.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-402547-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7vzcrx8kxfpfdibpwrpg4yn0sspc5b65-tabiew-0.9.0 \
  /nix/store/rqc3b12hfmb13hb0187p66shxsaiajni-tabiew-0.9.0-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-402547-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f5xncrfj146nr9mc7q6dlhn2fqvviyyi-tabiew-0.9.0 \
  /nix/store/z553rdg6a5m83c3z6ns2zxqjfpviqp34-tabiew-0.9.0-man
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- tabiew
- tabiew.man

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- tabiew
- tabiew.man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- tabiew
- tabiew.man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- tabiew
- tabiew.man
