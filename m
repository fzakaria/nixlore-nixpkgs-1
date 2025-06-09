From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluejay: 1.0.2 -> 1.0.3
Date: Mon, 09 Jun 2025 00:17:32 +0000
Message-ID: <415139.c2954353762@nixpkgs.nixlore.dev>
In-Reply-To: <415139@nixpkgs.nixlore.dev>
References: <415139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415139#issuecomment-2954353762
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415139`

Logs: https://github.com/FedericoSchonborn/nixpkgs-review-gha/actions/runs/15523974895

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415139-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/gd02vknni8f15sycm0l5fcx4cqsbrpmm-bluejay-1.0.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415139-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/b7d3mgrp6dapsr9pmyfrwabk985z16v1-bluejay-1.0.3
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- bluejay

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- bluejay
