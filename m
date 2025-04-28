From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-lang: init at 3.4.0
Date: Mon, 28 Apr 2025 09:08:49 +0000
Message-ID: <378105.c2834542056@nixpkgs.nixlore.dev>
In-Reply-To: <378105@nixpkgs.nixlore.dev>
References: <378105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378105#issuecomment-2834542056
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 378105`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14703169421

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378105-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9r3a0y09yb6igcb0iwv07fyy6qvf5r9n-leo-lang-2.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378105-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rhi679wnwnl5rqjbaq34yi5yrqpayx1w-leo-lang-2.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- leo-lang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- leo-lang

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- leo-lang

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- leo-lang
