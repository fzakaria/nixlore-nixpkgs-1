From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnicli: init at 2025.4.0
Date: Wed, 09 Apr 2025 18:33:58 +0000
Message-ID: <397421.c2790603451@nixpkgs.nixlore.dev>
In-Reply-To: <397421@nixpkgs.nixlore.dev>
References: <397421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397421#issuecomment-2790603451
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 397421`

Logs: https://github.com/ilarvne/nixpkgs-review-gha/actions/runs/14364114633

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-397421-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/jbkbq6mhcdrzvcrgpds1f44npyv081fm-omnicli-2025.4.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-397421-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/z1ffvdp4kwkxxiiafccbsyk4zkhafgy5-omnicli-2025.4.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-397421-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/rmv74avyj2bg4jwrsmqa76cz0acsk3j9-omnicli-2025.4.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-397421-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/97g3a1aby1mlddbpkbbb07hrvh3fn7pz-omnicli-2025.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- omnicli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- omnicli

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- omnicli

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- omnicli
