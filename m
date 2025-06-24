From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olivetin: 2025.6.6 -> 2025.6.22
Date: Tue, 24 Jun 2025 12:57:19 +0000
Message-ID: <419110.c3000384048@nixpkgs.nixlore.dev>
In-Reply-To: <419110@nixpkgs.nixlore.dev>
References: <419110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419110#issuecomment-3000384048
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419110`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15850770287

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-419110-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4ykzkg882fwpqy8g887fzh9r58cq1a7q-olivetin-2025.6.22
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-419110-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pky7801s639fi8bydmvnhr61ck0jlc10-olivetin-2025.6.22
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-419110-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j8r834ba6x9cv807rc2f6jvqfpm4x242-olivetin-2025.6.22
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin
