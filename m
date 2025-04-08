From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reddit-tui: init at 0.3.4
Date: Tue, 08 Apr 2025 17:17:50 +0000
Message-ID: <397162.c2787149779@nixpkgs.nixlore.dev>
In-Reply-To: <397162@nixpkgs.nixlore.dev>
References: <397162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397162#issuecomment-2787149779
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 397162`

Logs: https://github.com/ilarvne/nixpkgs-review-gha/actions/runs/14339569114

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-397162-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/r3hb6gr3j2xdxcd1dm05np90frwk63k3-reddit-tui-0.3.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-397162-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/d53my224gcs6ac07rm1nn0lzpzx9543k-reddit-tui-0.3.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-397162-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/yr0i5390dqahljg7hqf7zh7h2fm5sppp-reddit-tui-0.3.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-397162-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/5f0wr2rnxiry4jgy4dabri7mdrfm0b72-reddit-tui-0.3.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- reddit-tui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- reddit-tui

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- reddit-tui

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- reddit-tui
