From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluejay: 1.0.2 -> 1.0.3
Date: Sat, 14 Jun 2025 22:50:01 +0000
Message-ID: <416814.c2973309310@nixpkgs.nixlore.dev>
In-Reply-To: <416814@nixpkgs.nixlore.dev>
References: <416814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416814#issuecomment-2973309310
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 416814`

Logs: https://github.com/FedericoSchonborn/nixpkgs-review-gha/actions/runs/15656728137

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-416814-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/hqqxvb3v4bs77krkbzy3zr30bxhc7lg1-bluejay-1.0.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-416814-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/x3hqw6yig3lm1rdgb55bi7lb01i2zdlh-bluejay-1.0.3
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- bluejay

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- bluejay
