From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: add PATH wrapper
Date: Thu, 24 Apr 2025 18:08:57 +0000
Message-ID: <401501.c2828480368@nixpkgs.nixlore.dev>
In-Reply-To: <401501@nixpkgs.nixlore.dev>
References: <401501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401501#issuecomment-2828480368
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 401501`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14648353375

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401501-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nifg6q9hcgan4z0j1r1xm8lfm7xgl4mk-binwalk-3.1.0 \
  /nix/store/7svv1mbvpyz6c753c9wdbnbahf9pp3cp-diffoscope-293 \
  /nix/store/g5awjhbk0gnswma047klbqd2mhbrcd7l-diffoscope-293-dist \
  /nix/store/4m90abfvvb69739m8i7w0qrrcgdijdy6-diffoscope-293-man \
  /nix/store/4i8i93w91vi27ziipmz63zzmhq4iks83-ghidraninja-ghidra-scripts-unstable-2020-10-07
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401501-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/shm212vaagalcplhgy46y6qrnpjdbbhz-binwalk-3.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-401501-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sxlwiahqwv635hk5lcq8pg287sjr817q-binwalk-3.1.0 \
  /nix/store/gm6q3xal037j1512c54w2babkqzly01n-diffoscope-293 \
  /nix/store/k5qvxrq7p2nyb3iqph83nhzdh3gl38ml-diffoscope-293-dist \
  /nix/store/kjgh5ypwav990kw6cj5bnlshkc5b6a91-diffoscope-293-man \
  /nix/store/g2zbvn74lw2sr9zsfvdzp1n9sb4c835r-ghidraninja-ghidra-scripts-unstable-2020-10-07
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- binwalk
- diffoscope
- diffoscope.dist
- diffoscope.man
- ghidra-extensions.ghidraninja-ghidra-scripts

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ghidra-extensions.ghidraninja-ghidra-scripts

  :white_check_mark: 1 package built:

- binwalk

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man

  :white_check_mark: 2 packages built:

- binwalk
- ghidra-extensions.ghidraninja-ghidra-scripts

---
### `aarch64-darwin`

  :white_check_mark: 5 packages built:

- binwalk
- diffoscope
- diffoscope.dist
- diffoscope.man
- ghidra-extensions.ghidraninja-ghidra-scripts
