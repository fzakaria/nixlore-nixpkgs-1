From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tailwindcss-language-server: 0.14.4 -> 0.14.18, modernize
Date: Thu, 22 May 2025 20:31:51 +0000
Message-ID: <409882.c2902496636@nixpkgs.nixlore.dev>
In-Reply-To: <409882@nixpkgs.nixlore.dev>
References: <409882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409882#issuecomment-2902496636
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 409882`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15196171391

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409882-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6389q8m67ahxn43f2fddx92vy8fi28br-tailwindcss-language-server-0.14.18
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409882-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4cff9ls1c31z2cr1yj11v5cnzrpxwyar-tailwindcss-language-server-0.14.18
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-409882-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xykfss8skx6xki41spc6vyyr70pzl19r-tailwindcss-language-server-0.14.18
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- tailwindcss-language-server

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- tailwindcss-language-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tailwindcss-language-server
