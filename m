From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebook: init at 0.2.9
Date: Mon, 14 Apr 2025 14:02:26 +0000
Message-ID: <398406.c2801821984@nixpkgs.nixlore.dev>
In-Reply-To: <398406@nixpkgs.nixlore.dev>
References: <398406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398406#issuecomment-2801821984
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 398406`

Logs: https://github.com/ilarvne/nixpkgs-review-gha/actions/runs/14447366599

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-398406-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/acdgsgqqnifm890nbbl6xr6fmxm5bjiq-codebook-0.2.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-398406-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/q2gxpbqdzvp20wf7m7hg6saip820mffp-codebook-0.2.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-398406-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/nqnjalx4gdfidkn4iskgwlgjpnxdwjg7-codebook-0.2.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-398406-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/73sfvszf7332hlsknxnwpzsp59xn6ymi-codebook-0.2.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- codebook

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- codebook

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- codebook

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- codebook
