From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clink: init at 2024.12.07-unstable-2026-09-11
Date: Fri, 23 Oct 2026 21:49:10 +0000
Message-ID: <423352.c6375432897@nixpkgs.nixlore.dev>
In-Reply-To: <423352@nixpkgs.nixlore.dev>
References: <423352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423352#issuecomment-6375432897
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 423352`
Commit: [`f29c1d4e2b3dedaf1a1ec9a236fa2d4c619ca6c1`](https://github.com/NixOS/nixpkgs/commit/f29c1d4e2b3dedaf1a1ec9a236fa2d4c619ca6c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f29c1d4e2b3dedaf1a1ec9a236fa2d4c619ca6c1..pull/423352/head))
Merge: [`118d9050167522662c9ad0f075d5288636b00126`](https://github.com/NixOS/nixpkgs/commit/118d9050167522662c9ad0f075d5288636b00126)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40028842591/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cmcs0ynkqzb55wh36sjw1l6syrdfrd8q-clink-2024.12.07-unstable-2026-09-11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v3ka334xwwlql1nvxvy0wsdz40ai6cw3-clink-2024.12.07-unstable-2026-09-11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/np4f114cdfybkalwa974nbxkrsadijn3-clink-2024.12.07-unstable-2026-09-11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clink

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clink

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clink
