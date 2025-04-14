From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfmigrate: init at 0.4.1
Date: Mon, 14 Apr 2025 17:21:26 +0000
Message-ID: <398546.c2802384256@nixpkgs.nixlore.dev>
In-Reply-To: <398546@nixpkgs.nixlore.dev>
References: <398546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398546#issuecomment-2802384256
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 398546`

Logs: https://github.com/ilarvne/nixpkgs-review-gha/actions/runs/14451567433

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-398546-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/79npvyq2ff1im66dlj49803a846f1zav-tfmigrate-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-398546-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/sxilsxziyhp1jqs70z6vp0ji7azwbdnv-tfmigrate-0.4.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-398546-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/f59q4l5k87j8bcq7mnsp8lmgbr23dax0-tfmigrate-0.4.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-398546-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/wqwka3070j0ap9hgmym74ry9520d96b5-tfmigrate-0.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tfmigrate

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tfmigrate

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- tfmigrate

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- tfmigrate
