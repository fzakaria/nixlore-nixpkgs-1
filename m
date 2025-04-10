From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goshs: init at 1.0.2
Date: Thu, 10 Apr 2025 01:18:51 +0000
Message-ID: <366872.c2791308396@nixpkgs.nixlore.dev>
In-Reply-To: <366872@nixpkgs.nixlore.dev>
References: <366872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366872#issuecomment-2791308396
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 366872`

Logs: https://github.com/ilarvne/nixpkgs-review-gha/actions/runs/14370115656

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-366872-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/d4k7y4nmcqmcbs1m6w9wizmz7cw737zp-goshs-1.0.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-366872-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/6dafqfivgnpgkni6kjfdy6zl87d2b0qd-goshs-1.0.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-366872-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/df6q9cqc0jvg4rgma0r66a28p5rda86q-goshs-1.0.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-366872-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/l953msrh9kjqz3lnlka9y65ckfddgcg2-goshs-1.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- goshs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goshs

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- goshs

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- goshs
