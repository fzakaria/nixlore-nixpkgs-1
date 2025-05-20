From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goverter: 1.8.2 -> 1.8.3
Date: Tue, 20 May 2025 18:07:13 +0000
Message-ID: <408527.c2895374649@nixpkgs.nixlore.dev>
In-Reply-To: <408527@nixpkgs.nixlore.dev>
References: <408527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408527#issuecomment-2895374649
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 408527`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15144624109

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-408527-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rn490ax574g0jgxblvxs11fjxa8vifx4-goverter-1.8.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-408527-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bm27dq5blj7bf3lpd4am6vpp7mn2kb7f-goverter-1.8.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-408527-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9v8kdf2yxjlmnz00va2y9sj5gnkfqr45-goverter-1.8.3
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- goverter

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- goverter

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- goverter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- goverter
