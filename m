From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] neural-amp-modeler-lv2: fix build with CMake 4.5
Date: Fri, 11 Dec 2026 15:31:45 +0000
Message-ID: <600801.c7625485999@nixpkgs.nixlore.dev>
In-Reply-To: <600801@nixpkgs.nixlore.dev>
References: <600801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600801#issuecomment-7625485999
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 600801`
Commit: [`55d69f105bc32a4be81ac8f4b2fdaa3f88cef170`](https://github.com/NixOS/nixpkgs/commit/55d69f105bc32a4be81ac8f4b2fdaa3f88cef170) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55d69f105bc32a4be81ac8f4b2fdaa3f88cef170..pull/600801/head))
Merge: [`67c57ce136f0bef1f956cf01ca398d8c456c5d7f`](https://github.com/NixOS/nixpkgs/commit/67c57ce136f0bef1f956cf01ca398d8c456c5d7f)

Triggered by @gabyx (647437)
Logs: https://github.com/gabyx/nixpkgs-review-gha/actions/runs/48813989793/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/kdv53cbhx6chcr09flshzqk3m8gaxxpc-neural-amp-modeler-lv2-0.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/bfalzsjwrqwi573xc5gpm4dd4m8500hb-neural-amp-modeler-lv2-0.2.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- neural-amp-modeler-lv2

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- neural-amp-modeler-lv2
