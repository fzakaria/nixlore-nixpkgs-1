From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.10.2 -> 0.11.1
Date: Mon, 05 May 2025 23:06:20 +0000
Message-ID: <403864.c2852580397@nixpkgs.nixlore.dev>
In-Reply-To: <403864@nixpkgs.nixlore.dev>
References: <403864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403864#issuecomment-2852580397
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 403864`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14847896889

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-403864-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dlpf4y7m89vgmi3dyfprkxnjabxf10kj-beszel-0.11.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-403864-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xihi25nb84jd36fc0ard5kk15b9z1lnh-beszel-0.11.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-403864-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4p6npkxqkzfvrh6vq0kk9533ja231caa-beszel-0.11.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- beszel

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- beszel

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- beszel

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- beszel
