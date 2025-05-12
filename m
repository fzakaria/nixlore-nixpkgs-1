From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluejay: init at 1.0.2
Date: Mon, 12 May 2025 11:46:40 +0000
Message-ID: <399921.c2872245677@nixpkgs.nixlore.dev>
In-Reply-To: <399921@nixpkgs.nixlore.dev>
References: <399921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399921#issuecomment-2872245677
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 399921`

Logs: https://github.com/FedericoSchonborn/nixpkgs-review-gha/actions/runs/14971341524

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-399921-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/7ccmxa6q469vajcvyw9dm63wx18b62ih-bluejay-1.0.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-399921-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/a5igwln564pimn2bcqzsi08ms5fn6jc6-bluejay-1.0.2
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- bluejay

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- bluejay
