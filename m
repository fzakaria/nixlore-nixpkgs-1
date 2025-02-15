From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koto-ls: init at 0.15.0
Date: Sat, 15 Feb 2025 14:16:33 +0000
Message-ID: <382317.c2660943336@nixpkgs.nixlore.dev>
In-Reply-To: <382317@nixpkgs.nixlore.dev>
References: <382317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382317#issuecomment-2660943336
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 382317`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13345726277

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-382317-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/a8zm7dgg1lccjrqap09kf8cbfq3rhf0a-koto-ls-0.15.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-382317-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b5w8vl4rg0x0h71rnc2n3js5pnfi0z60-koto-ls-0.15.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-382317-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p8rfxk6z489bhdm0i1mdqsk2fyf5sl2g-koto-ls-0.15.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-382317-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/svcgvl61167kh8h3cvc13wigg88hrny9-koto-ls-0.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- koto-ls

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- koto-ls

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- koto-ls

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- koto-ls
