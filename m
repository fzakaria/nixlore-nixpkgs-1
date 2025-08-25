From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anytype: 0.46.5 -> 0.49.2
Date: Mon, 25 Aug 2025 17:31:38 +0000
Message-ID: <411491.c3221134183@nixpkgs.nixlore.dev>
In-Reply-To: <411491@nixpkgs.nixlore.dev>
References: <411491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411491#issuecomment-3221134183
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411491`
Commit: [`327eae33cd776a8bb7f1ab07682edb52a7aa4c56`](https://github.com/NixOS/nixpkgs/commit/327eae33cd776a8bb7f1ab07682edb52a7aa4c56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/327eae33cd776a8bb7f1ab07682edb52a7aa4c56..pull/411491/head))
Merge: [`36e45896c631ecfed3383d530096de7abcc0ef4d`](https://github.com/NixOS/nixpkgs/commit/36e45896c631ecfed3383d530096de7abcc0ef4d)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/17215719731

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411491-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/58liaki2xdlg9smz74c9fyah280vnx01-anytype-heart-0.43.0-rc02 \
  /nix/store/g7m1f8wwbcprab23cnw2v2nc8f6cma8j-anytype-0.49.2 \
  /nix/store/li7hdyfnf4smx65r0fhhi7590q0y9irj-tantivy-go-1.0.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411491-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/2klkblmazi7mk40ygls332wan18npv9s-anytype-0.49.2 \
  /nix/store/pqvf2xf2q9ga02nfbb8q7rlhv7idimb3-anytype-heart-0.43.0-rc02 \
  /nix/store/f3bs36hlkmkx9j65c65z5lvgnbm5asxn-tantivy-go-1.0.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411491-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/r7mvwih06d6m7ah1lg8y8qwdifmbxr4g-tantivy-go-1.0.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411491-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/chj7c2hbnpcw5fwsbi4jd086a19zamxm-tantivy-go-1.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- anytype
- anytype-heart
- tantivy-go

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- anytype
- anytype-heart
- tantivy-go

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- anytype
- anytype-heart

  :white_check_mark: 1 package built:

- tantivy-go

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- anytype
- anytype-heart

  :white_check_mark: 1 package built:

- tantivy-go
