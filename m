From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scenedetect: init at 0.6.6
Date: Fri, 25 Apr 2025 10:26:37 +0000
Message-ID: <401450.c2830029692@nixpkgs.nixlore.dev>
In-Reply-To: <401450@nixpkgs.nixlore.dev>
References: <401450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401450#issuecomment-2830029692
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 401450`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14662364610

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401450-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mz1s5b51dd5pwb1az1jqwqfzy283wacg-python3.12-scenedetect-0.6.6 \
  /nix/store/2sy9cwvh5w64zf2zv2h4b7nkx8ijfhaz-python3.12-scenedetect-0.6.6-dist \
  /nix/store/bydvfac720m5cgv3j6p9bfdwdbb3zjhj-python3.13-scenedetect-0.6.6 \
  /nix/store/kbjfc48qi6kv7alf8fd3skmx2abff2di-python3.13-scenedetect-0.6.6-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401450-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qy626kwsmk6wrfgrxcp4hzlmb4dlhiv5-python3.12-scenedetect-0.6.6 \
  /nix/store/z33plyvqcqgspxkxrjc45i62bym13cya-python3.12-scenedetect-0.6.6-dist \
  /nix/store/nbi4rzy3kx499p2wjqils15rh1m6sv2z-python3.13-scenedetect-0.6.6 \
  /nix/store/8q12cimz2f5h4qnhf7sil8qxkixk1pgh-python3.13-scenedetect-0.6.6-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-401450-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2dlck76z6ckvf7lflkq07v09x2xrxgp6-python3.12-scenedetect-0.6.6 \
  /nix/store/pvvcs6033095aixqgy09ciazlj3v442g-python3.12-scenedetect-0.6.6-dist \
  /nix/store/anjjadpfpwgrwbw8y8810cnl2p6avw2s-python3.13-scenedetect-0.6.6 \
  /nix/store/ksc0n714lhdgshk2lnsbrf6dz4ddbw8w-python3.13-scenedetect-0.6.6-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.scenedetect
- python312Packages.scenedetect.dist
- python313Packages.scenedetect
- python313Packages.scenedetect.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.scenedetect
- python312Packages.scenedetect.dist
- python313Packages.scenedetect
- python313Packages.scenedetect.dist

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.scenedetect
- python312Packages.scenedetect.dist
- python313Packages.scenedetect
- python313Packages.scenedetect.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.scenedetect
- python312Packages.scenedetect.dist
- python313Packages.scenedetect
- python313Packages.scenedetect.dist
