From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wasabibackend: 2.0.2.1 -> 2.3.1
Date: Tue, 23 Sep 2025 08:14:01 +0000
Message-ID: <361232.c3322886038@nixpkgs.nixlore.dev>
In-Reply-To: <361232@nixpkgs.nixlore.dev>
References: <361232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361232#issuecomment-3322886038
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 361232`
Commit: [`216707af62de56b90fa30f05ef87907a3ae3284d`](https://github.com/NixOS/nixpkgs/commit/216707af62de56b90fa30f05ef87907a3ae3284d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/216707af62de56b90fa30f05ef87907a3ae3284d..pull/361232/head))
Merge: [`4967b31820a39eefbb1058ec38390589d7930d2a`](https://github.com/NixOS/nixpkgs/commit/4967b31820a39eefbb1058ec38390589d7930d2a)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/17939599841

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-361232-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/j8q026cbnq8f5n0fs3r4l422c2cx8q0g-wasabibackend-2.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wasabibackend

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
