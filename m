From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-seek: init at 0.1.0
Date: Sat, 03 May 2025 13:24:58 +0000
Message-ID: <403577.c2848627766@nixpkgs.nixlore.dev>
In-Reply-To: <403577@nixpkgs.nixlore.dev>
References: <403577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403577#issuecomment-2848627766
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 403577`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14811230640

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-403577-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9p83jak7pdfw77q0ahxvhgkg1mm0rdfh-cargo-seek-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-403577-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fv2sl58x2d2lmgx8hvg2x7a3vy8vh31h-cargo-seek-0.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-403577-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z1yqbvgha8p5ywsdy46hm9wjpcfnk61n-cargo-seek-0.1.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-seek

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-seek

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-seek

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-seek
