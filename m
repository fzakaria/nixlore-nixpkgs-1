From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 3.7.12 -> 3.7.13
Date: Sat, 15 Feb 2025 00:06:16 +0000
Message-ID: <382137.c2660543731@nixpkgs.nixlore.dev>
In-Reply-To: <382137@nixpkgs.nixlore.dev>
References: <382137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382137#issuecomment-2660543731
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 382137`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13339448412

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-382137-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pyzqyvhqh0mdzljpi99lv3iqva0gjfin-zipline-3.7.13
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-382137-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/85njl3619ns92nn737ck099gj49c7fh6-zipline-3.7.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zipline

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zipline
