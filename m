From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olivetin: 2025.6.1 -> 2025.6.6
Date: Fri, 06 Jun 2025 22:18:37 +0000
Message-ID: <414598.c2950940658@nixpkgs.nixlore.dev>
In-Reply-To: <414598@nixpkgs.nixlore.dev>
References: <414598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414598#issuecomment-2950940658
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414598`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15500648037

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414598-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q87nlis1ja0c4w9494kyrfm0nmwh7f9x-olivetin-2025.6.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414598-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9hna4dklfi7avg2ql2l958lqxwchxqap-olivetin-2025.6.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-414598-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dzia20s11rg87nzq8s5jzkzizv8q6nb0-olivetin-2025.6.6
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin
