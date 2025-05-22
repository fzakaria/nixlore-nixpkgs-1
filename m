From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mask: enable tests, modernize, adopt
Date: Thu, 22 May 2025 23:06:26 +0000
Message-ID: <409942.c2902820064@nixpkgs.nixlore.dev>
In-Reply-To: <409942@nixpkgs.nixlore.dev>
References: <409942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409942#issuecomment-2902820064
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 409942`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15198423238

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409942-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qhwfvanbhjy349fdfmznzzfrabr1vw3b-mask-0.11.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409942-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ppwdzg643a5vla6y92x37vynpb34dbiz-mask-0.11.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-409942-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z4a9m42wdmzbfi8lqcsnp8llapydrq8x-mask-0.11.6
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- mask

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- mask

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mask

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mask
