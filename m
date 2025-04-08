From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hours: init at 0.5.0
Date: Tue, 08 Apr 2025 14:56:47 +0000
Message-ID: <396527.c2786735902@nixpkgs.nixlore.dev>
In-Reply-To: <396527@nixpkgs.nixlore.dev>
References: <396527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396527#issuecomment-2786735902
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 396527`

Logs: https://github.com/ilarvne/nixpkgs-review-gha/actions/runs/14335073963

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-396527-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/zm75jrj0q4m5dmyvhs067jlvcz5jy99l-hours-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-396527-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/jd43rcjwqd17xqd18xk23isv3gvfimiv-hours-0.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-396527-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/7z1l6il70ss2hyw4v5r5mc9r6a54fn0z-hours-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-396527-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/0h86yclxkirxrg337h2131vimbqn05gx-hours-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hours

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hours

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- hours

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- hours
