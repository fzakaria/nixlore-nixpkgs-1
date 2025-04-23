From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluxcd-operator: init at 0.19.0
Date: Wed, 23 Apr 2025 21:06:24 +0000
Message-ID: <401176.c2825503405@nixpkgs.nixlore.dev>
In-Reply-To: <401176@nixpkgs.nixlore.dev>
References: <401176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401176#issuecomment-2825503405
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 401176`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14627971797

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401176-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vmpggaxdrap4q9pl9lk73lbyhjan59vc-fluxcd-operator-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401176-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/aa5hjqa63llz7ia8n1znaqgqh56fzq1b-fluxcd-operator-0.19.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-401176-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/85hplc0sf8y0jm1my6f4gb98blwvqmri-fluxcd-operator-0.19.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fluxcd-operator

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fluxcd-operator

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- fluxcd-operator

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- fluxcd-operator
