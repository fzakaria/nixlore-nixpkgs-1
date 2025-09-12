From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tektoncd-cli-pac: init at 0.37.0
Date: Fri, 12 Sep 2025 22:59:24 +0000
Message-ID: <411357.c3287051460@nixpkgs.nixlore.dev>
In-Reply-To: <411357@nixpkgs.nixlore.dev>
References: <411357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411357#issuecomment-3287051460
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411357`
Commit: [`ac286dbcea4176c24292299701a6d18e24989d0a`](https://github.com/NixOS/nixpkgs/commit/ac286dbcea4176c24292299701a6d18e24989d0a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac286dbcea4176c24292299701a6d18e24989d0a..pull/411357/head))
Merge: [`ea164f8e9fd336cffbd900734065e231485bc9e5`](https://github.com/NixOS/nixpkgs/commit/ea164f8e9fd336cffbd900734065e231485bc9e5)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17687618300

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411357-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2p55m1k6v1kxq3xd38s7nlx3rc60k102-tkn-pac-0.37.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411357-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/al4x2v6hrp67na8zmw30i8f014jfpgs3-tkn-pac-0.37.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411357-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f232c9rgiv4yl2x0i59y4m4sjf1dvdh7-tkn-pac-0.37.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411357-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p5x3vsh57k4raxp1mnzkf9qcvfc28nl7-tkn-pac-0.37.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tektoncd-cli-pac

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tektoncd-cli-pac

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tektoncd-cli-pac

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tektoncd-cli-pac
