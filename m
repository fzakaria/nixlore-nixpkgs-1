From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camilladsp: init at 3.0.1
Date: Tue, 06 May 2025 16:57:48 +0000
Message-ID: <403234.c2855297067@nixpkgs.nixlore.dev>
In-Reply-To: <403234@nixpkgs.nixlore.dev>
References: <403234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403234#issuecomment-2855297067
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 403234`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14865198997

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-403234-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w6i76ygdscfqwsdnw7g3dimasy12ngfb-camilladsp-3.0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-403234-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rhw6dzlw04k5ir0810i894qqldhc4i7f-camilladsp-3.0.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- camilladsp

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- camilladsp

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- camilladsp

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- camilladsp
