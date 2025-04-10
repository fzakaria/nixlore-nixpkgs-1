From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslicer: init at 0.2.1
Date: Thu, 10 Apr 2025 15:47:37 +0000
Message-ID: <396518.c2794312884@nixpkgs.nixlore.dev>
In-Reply-To: <396518@nixpkgs.nixlore.dev>
References: <396518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396518#issuecomment-2794312884
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 396518`

Logs: https://github.com/ilarvne/nixpkgs-review-gha/actions/runs/14384384399

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-396518-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/gp5qzbbx5rxvixh6f3zcdd1ldrj1nkxw-mslicer-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-396518-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/520id8j5zbxv11pb96nyy8957gw04vcj-mslicer-0.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mslicer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mslicer

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- mslicer

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mslicer
