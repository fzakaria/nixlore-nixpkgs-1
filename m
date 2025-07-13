From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergiraf: do not install "mgf_dev"
Date: Sun, 13 Jul 2025 12:14:50 +0000
Message-ID: <424807.c3067012511@nixpkgs.nixlore.dev>
In-Reply-To: <424807@nixpkgs.nixlore.dev>
References: <424807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424807#issuecomment-3067012511
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424807`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16248855931

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-424807-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3nmfgyvbvlx0jllyx24z8s3z68y0820q-mergiraf-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-424807-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9cyngiyvxg0fh1fgamqfhvgm9ymjk7az-mergiraf-0.11.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-424807-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/72d5r3d4ff0nm3af2sz5a80iwcqlr4bk-mergiraf-0.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mergiraf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mergiraf

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mergiraf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mergiraf
