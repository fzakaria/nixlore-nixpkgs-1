From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcat: init at 0.1.5
Date: Wed, 30 Apr 2025 17:07:16 +0000
Message-ID: <403103.c2842676145@nixpkgs.nixlore.dev>
In-Reply-To: <403103@nixpkgs.nixlore.dev>
References: <403103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403103#issuecomment-2842676145
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 403103`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14759829828

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-403103-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1wwcqigakhsj48bl8xs38dv8pxanw0rz-mcat-0.1.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-403103-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/iwqhivj6kz3hix7b2fr5a0kv842bnq1s-mcat-0.1.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-403103-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ii344sp51jq6nn290q26sipb6phpwmjq-mcat-0.1.5
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- mcat

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- mcat

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mcat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mcat
