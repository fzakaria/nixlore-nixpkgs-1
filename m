From: "0xf61" <0xf61@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-scanner: init at 1.0.1
Date: Sat, 29 Mar 2025 09:45:13 +0000
Message-ID: <394247.c2763259229@nixpkgs.nixlore.dev>
In-Reply-To: <394247@nixpkgs.nixlore.dev>
References: <394247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394247#issuecomment-2763259229
X-GitHub-Login: 0xf61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 394247`

Logs: https://github.com/0xF61/nixpkgs-review-gha/actions/runs/14144454721

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394247-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cachixfornix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cachixfornix.cachix.org-1:CN3Rm7iBM+QgZkAy7U9vJ65NGthr7neAeQkRzqzWZZk=
  ' \
  /nix/store/b171g7a1zr8c121x2wnm2wjd8jmc4zwy-http-scanner-1.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- http-scanner

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- http-scanner
