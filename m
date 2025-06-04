From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dust: 1.2.0 -> 1.2.1
Date: Wed, 04 Jun 2025 20:16:58 +0000
Message-ID: <414023.c2941343872@nixpkgs.nixlore.dev>
In-Reply-To: <414023@nixpkgs.nixlore.dev>
References: <414023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414023#issuecomment-2941343872
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414023`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15451685273

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414023-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/a2bll2rnaq90izf1jwai213pqscfhg30-du-dust-1.2.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414023-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mfwanrhbxdncjxwx5iy2p0hyh4y6clgd-du-dust-1.2.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-414023-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p3wx384znv7zhjlcy9ycn5kiv40ifc4b-du-dust-1.2.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- dust

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- dust

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dust

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dust
