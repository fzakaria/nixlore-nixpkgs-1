From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: add PATH wrapper
Date: Thu, 24 Apr 2025 20:28:54 +0000
Message-ID: <401501.c2828783293@nixpkgs.nixlore.dev>
In-Reply-To: <401501@nixpkgs.nixlore.dev>
References: <401501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401501#issuecomment-2828783293
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 401501`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14650793087

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401501-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i5amrq78wvpbarrppn4iqrj9hx2x66p6-binwalk-3.1.0 \
  /nix/store/3nhw4aflfqmapiz9ndssiwg9aiyb2w5l-diffoscope-293 \
  /nix/store/3frrxs1b725jzj0caz3f6wl9jzsdks63-diffoscope-293-dist \
  /nix/store/ijj1zzzxilibf7wq7h89n7dlsqynx309-diffoscope-293-man \
  /nix/store/914633xd7d2hj00gdzmdwzk1jz91xj96-ghidraninja-ghidra-scripts-unstable-2020-10-07
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401501-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k4c9xa658wfvpc33qwflvizf2n6gk0nj-binwalk-3.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-401501-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kmc7am29grxjb1xwv3qnw47i1x3n7khx-binwalk-3.1.0 \
  /nix/store/pl1bmz4ks6rh560s4hkkbj5xxvh0xhnw-diffoscope-293 \
  /nix/store/3547ma72vs0znvwdc6gdczr1j2hvv07b-diffoscope-293-dist \
  /nix/store/pmiivl70cbl6m1gm5qwfg56md1s2ly7f-diffoscope-293-man \
  /nix/store/j9pwzamha6k8ijzwn2x731s7f60w3hcm-ghidraninja-ghidra-scripts-unstable-2020-10-07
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
