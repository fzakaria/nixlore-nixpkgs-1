From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runmd: init at 1.4.1
Date: Wed, 09 Apr 2025 20:11:21 +0000
Message-ID: <397425.c2790888111@nixpkgs.nixlore.dev>
In-Reply-To: <397425@nixpkgs.nixlore.dev>
References: <397425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397425#issuecomment-2790888111
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 397425`

Logs: https://github.com/ilarvne/nixpkgs-review-gha/actions/runs/14365988337

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-397425-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/s92jhfmchjix4cn5gr295wmyh2frywhy-runmd-1.4.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-397425-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/rvjljinx89qdvfd18all29bpfsiarcvi-runmd-1.4.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-397425-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/sbad6l78d5d5i5fswhk807xay88qzb9p-runmd-1.4.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-397425-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/jd0q72h2ns6c8yayaa7si921x1rxayg8-runmd-1.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- runmd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- runmd

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- runmd

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- runmd
