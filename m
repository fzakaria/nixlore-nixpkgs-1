From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reader: 0.4.5 -> 0.4.6
Date: Thu, 30 Jan 2025 00:00:23 +0000
Message-ID: <377836.c2623202959@nixpkgs.nixlore.dev>
In-Reply-To: <377836@nixpkgs.nixlore.dev>
References: <377836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377836#issuecomment-2623202959
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 377836`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13042667112

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377836-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s0fbp2571m6xfzjxm11is4966f9iw9q1-reader-0.4.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377836-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6s6b0bqw4m19jb0vwqq1n51ipjqjvqbz-reader-0.4.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377836-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5asgq0nzvxpsn67pms78l865q7g6illm-reader-0.4.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377836-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z05fr0cz8cccrsaksfmni1jrb16sf256-reader-0.4.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- reader

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- reader

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- reader

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- reader
