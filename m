From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termshot: 0.5.0 -> 0.6.0
Date: Sat, 28 Jun 2025 20:57:40 +0000
Message-ID: <420849.c3016027713@nixpkgs.nixlore.dev>
In-Reply-To: <420849@nixpkgs.nixlore.dev>
References: <420849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420849#issuecomment-3016027713
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420849`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15948063281

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-420849-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nh70a67ls0bhays882135my2f7wy6mnx-termshot-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-420849-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vjbx30q65iq3farfas0qf9m50yimmr2w-termshot-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-420849-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5n1jww1dk4wiz8ivy6m7v2wq6kjnhh40-termshot-0.6.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- termshot

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- termshot

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- termshot

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- termshot
