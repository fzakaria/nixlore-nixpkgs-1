From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pathplanner: init at 2026.1.2
Date: Tue, 21 Jul 2026 07:31:52 +0000
Message-ID: <385735.c5031304611@nixpkgs.nixlore.dev>
In-Reply-To: <385735@nixpkgs.nixlore.dev>
References: <385735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385735#issuecomment-5031304611
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 385735`
Commit: [`ee699dad3a2b91b1218c9163f4b440cbd2a11334`](https://github.com/NixOS/nixpkgs/commit/ee699dad3a2b91b1218c9163f4b440cbd2a11334) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee699dad3a2b91b1218c9163f4b440cbd2a11334..pull/385735/head))
Merge: [`65a1bfc9fee50186cb9e5b5d0cc02668f3f37b8f`](https://github.com/NixOS/nixpkgs/commit/65a1bfc9fee50186cb9e5b5d0cc02668f3f37b8f)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/29810556018/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/nsssxg7m28xl3dsf8p1331k7p6301z95-pathplanner-2026.1.2 \
  /nix/store/bzw9cm9rabxg7xivhfim5kpdlfm0clky-pathplanner-2026.1.2-debug \
  /nix/store/paahby4gabg1551ln58xx0vmjwdphjbd-pathplanner-2026.1.2-pubcache
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/qysbzwj6xyrmc3g8hcq9nmw9zg0r1pmm-pathplanner-2026.1.2-pubcache \
  /nix/store/1qjs7phg0jgmrzfl36781rchzz3ahgqs-pathplanner-2026.1.2 \
  /nix/store/v48q90an2q31k96m3f6i4pj0gxna2x9m-pathplanner-2026.1.2-debug
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- pathplanner

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- pathplanner
