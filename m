From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scotty: init at 0.4.1
Date: Thu, 10 Apr 2025 21:05:46 +0000
Message-ID: <395363.c2795166869@nixpkgs.nixlore.dev>
In-Reply-To: <395363@nixpkgs.nixlore.dev>
References: <395363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395363#issuecomment-2795166869
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 395363`

Logs: https://github.com/ilarvne/nixpkgs-review-gha/actions/runs/14390175380

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-395363-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/mwr3rv9cbhmjxw0dqhj8hh99bax88b9i-scotty-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-395363-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/1qqzq30bb5bp0xsmsdbb87h59zpfl603-scotty-0.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scotty

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- scotty

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- scotty

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- scotty
