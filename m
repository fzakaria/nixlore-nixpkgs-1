From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] ttl: 0.26.0 -> 0.27.2
Date: Fri, 11 Dec 2026 12:44:17 +0000
Message-ID: <600762.c7620828700@nixpkgs.nixlore.dev>
In-Reply-To: <600762@nixpkgs.nixlore.dev>
References: <600762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600762#issuecomment-7620828700
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 600762`
Commit: [`a3fd6a439a1aee2a3c98807954d13a1aa97ec734`](https://github.com/NixOS/nixpkgs/commit/a3fd6a439a1aee2a3c98807954d13a1aa97ec734) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3fd6a439a1aee2a3c98807954d13a1aa97ec734..pull/600762/head))
Merge: [`35104e2a8ae96bee36ce3917756e62adfd8f9dfd`](https://github.com/NixOS/nixpkgs/commit/35104e2a8ae96bee36ce3917756e62adfd8f9dfd)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/48782495788/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/hplcmy9xkd13wv61a6ksjnplcy9ng3s7-ttl-0.27.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/591ahzwda3q4zmmqz58n97v7dmwxl0i9-ttl-0.27.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/cgamrfjv9vj6zpq00f3zz5ck507p9cwf-ttl-0.27.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ttl

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ttl

---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 1 package built:

- ttl
