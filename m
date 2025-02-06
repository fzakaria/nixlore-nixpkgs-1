From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iwe: init at 0.0.17
Date: Thu, 06 Feb 2025 01:01:51 +0000
Message-ID: <379477.c2638371558@nixpkgs.nixlore.dev>
In-Reply-To: <379477@nixpkgs.nixlore.dev>
References: <379477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379477#issuecomment-2638371558
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 379477`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13169496878

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-379477-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xxwny1xh3gjhx47g0lva6x1hjh80hg7l-iwe-0.0.15
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-379477-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/29vpmhia3dyksrsxyfkrmfiz28xfkm3n-iwe-0.0.15
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-379477-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i9lygd65kvww317mh8z5b5i9x5fjq3qw-iwe-0.0.15
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-379477-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yimhs79jav63sdkqm4ph0a218fl9mskb-iwe-0.0.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- iwe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- iwe

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- iwe

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- iwe
