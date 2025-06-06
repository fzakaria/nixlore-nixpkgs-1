From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] zipline: 4.1.0 -> 4.1.1
Date: Fri, 06 Jun 2025 15:44:07 +0000
Message-ID: <414544.c2949682192@nixpkgs.nixlore.dev>
In-Reply-To: <414544@nixpkgs.nixlore.dev>
References: <414544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414544#issuecomment-2949682192
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414544`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15494146931

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414544-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/smq8klarab0jqmkbx65ir049kyqa07jd-zipline-4.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414544-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/85kgnp8vdzl7scmhk4sr4yzrvvpq9kxx-zipline-4.1.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-414544-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rx9dzw7sxxck6cv1dybvq3hkpkajvv6d-zipline-4.1.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- zipline

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- zipline

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zipline
