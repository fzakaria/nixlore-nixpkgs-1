From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kokkos: 5.2.2 -> 5.3.1
Date: Sat, 21 Nov 2026 22:15:01 +0000
Message-ID: <591180.c7070046109@nixpkgs.nixlore.dev>
In-Reply-To: <591180@nixpkgs.nixlore.dev>
References: <591180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591180#issuecomment-7070046109
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121221501.A6ZKD1X-fk81hN_ts3E7D9kme9xvr6m6zRUQXIOKlT4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591180`
Commit: [`293fc1d1dad1efaf3a75826081e3e5dba86a1b8d`](https://github.com/NixOS/nixpkgs/commit/293fc1d1dad1efaf3a75826081e3e5dba86a1b8d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/293fc1d1dad1efaf3a75826081e3e5dba86a1b8d..pull/591180/head))
Merge: [`c75e7de6518d1f91a25dc9f24c8a813e3cc0573a`](https://github.com/NixOS/nixpkgs/commit/c75e7de6518d1f91a25dc9f24c8a813e3cc0573a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44954278153/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/az54wjzvfnrpjpmclv3686xx7iq3afhr-kokkos-5.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4m5navskdcr7nvkmvw203wrmhbvf44nh-kokkos-5.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kokkos

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kokkos
