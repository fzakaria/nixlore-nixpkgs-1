From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kdlfmt: 0.1.0 -> 0.1.2, modernize, adopt
Date: Fri, 20 Jun 2025 14:06:38 +0000
Message-ID: <418449.c2991769065@nixpkgs.nixlore.dev>
In-Reply-To: <418449@nixpkgs.nixlore.dev>
References: <418449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418449#issuecomment-2991769065
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418449`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15780572408

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418449-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bnxygipp75938s51116ff7gxcdabjs0f-kdlfmt-0.1.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418449-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i4r15izpak312vakaa1byvvd5aa5kx91-kdlfmt-0.1.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-418449-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6gjjwvc2pfgzdlprvx2iw8bj43aq97l3-kdlfmt-0.1.2
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- kdlfmt

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- kdlfmt

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kdlfmt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kdlfmt
