From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tikz-editor: 1.3.0 -> 1.4.0
Date: Sat, 12 Dec 2026 02:27:57 +0000
Message-ID: <601121.c7642363885@nixpkgs.nixlore.dev>
In-Reply-To: <601121@nixpkgs.nixlore.dev>
References: <601121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601121#issuecomment-7642363885
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601121`
Commit: [`f343625f567096bb2637f3da074bb245a5b1159d`](https://github.com/NixOS/nixpkgs/commit/f343625f567096bb2637f3da074bb245a5b1159d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f343625f567096bb2637f3da074bb245a5b1159d..pull/601121/head))
Merge: [`e2f0d32a37da0cefe3352c4e5f678a66513d5666`](https://github.com/NixOS/nixpkgs/commit/e2f0d32a37da0cefe3352c4e5f678a66513d5666)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/48917922607/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/h3wfn4qi8lzlgn5gszvkgymdblz6hybi-tikz-editor-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/90dhsd2150zmkas7xm4ay180kfhyp3ip-tikz-editor-1.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/d1kdz2wd7bpryhzxgq8hgkbw893r9g21-tikz-editor-1.4.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- tikz-editor

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- tikz-editor

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- tikz-editor
