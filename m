From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniserve: 0.29.0 -> 0.31.0
Date: Sun, 13 Jul 2025 23:47:51 +0000
Message-ID: <424953.c3067402813@nixpkgs.nixlore.dev>
In-Reply-To: <424953@nixpkgs.nixlore.dev>
References: <424953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424953#issuecomment-3067402813
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424953`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16254535052

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-424953-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/43qzdkz9vqzbkz7901hmrja9gczarh1n-miniserve-0.31.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-424953-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m4wkisrnkmc79jhgfbzppmxrqy2k67va-miniserve-0.31.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-424953-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1mdkdg2y9j35zf6dnj8ywadvx9j8034q-miniserve-0.31.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miniserve

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- miniserve

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- miniserve

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- miniserve
