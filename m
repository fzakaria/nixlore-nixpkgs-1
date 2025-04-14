From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hidapitester: init at 0.5
Date: Mon, 14 Apr 2025 19:34:27 +0000
Message-ID: <398429.c2802800023@nixpkgs.nixlore.dev>
In-Reply-To: <398429@nixpkgs.nixlore.dev>
References: <398429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398429#issuecomment-2802800023
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 398429`

Logs: https://github.com/ilarvne/nixpkgs-review-gha/actions/runs/14454077672

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-398429-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/89awaxazmmw1f09icf4pnqid2jc08a8z-hidapitester-0.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-398429-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/drp8bma1gbwlc2xpmk7jjglfs1gxaxml-hidapitester-0.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hidapitester

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hidapitester
