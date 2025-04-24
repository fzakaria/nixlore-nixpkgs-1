From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dscanner: init at 0.15.2
Date: Thu, 24 Apr 2025 21:39:49 +0000
Message-ID: <400353.c2828921211@nixpkgs.nixlore.dev>
In-Reply-To: <400353@nixpkgs.nixlore.dev>
References: <400353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400353#issuecomment-2828921211
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 400353`

Logs: https://github.com/ilarvne/nixpkgs-review-gha/actions/runs/14650817099

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-400353-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/4m6j2lc7qhsz4q8dhig5fyn1s8l7wl50-dscanner-0.15.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-400353-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/fxb984wshdanakkh0c9zq61k5a06g2jd-dscanner-0.15.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-400353-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/4byxbralflmsfrc5vr51ab2d6rdx8051-dscanner-0.15.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-400353-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/qcw0l2pspdvbj9sb20d5mbfrq52jq3gf-dscanner-0.15.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dscanner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dscanner

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- dscanner

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- dscanner
