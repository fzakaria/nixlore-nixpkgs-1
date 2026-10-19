From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clink: init at 2024.12.07-unstable-2026-09-11
Date: Mon, 19 Oct 2026 23:34:49 +0000
Message-ID: <423352.c6279703294@nixpkgs.nixlore.dev>
In-Reply-To: <423352@nixpkgs.nixlore.dev>
References: <423352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423352#issuecomment-6279703294
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 423352`
Commit: [`e527cdccc43e8ec36e7a72cb7d03eeae66896b8b`](https://github.com/NixOS/nixpkgs/commit/e527cdccc43e8ec36e7a72cb7d03eeae66896b8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e527cdccc43e8ec36e7a72cb7d03eeae66896b8b..pull/423352/head))
Merge: [`3135d54b790340dc84d129724be0583b015b7fc1`](https://github.com/NixOS/nixpkgs/commit/3135d54b790340dc84d129724be0583b015b7fc1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39341624152/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cds8gfd1g7ab2n0d66fvq0rbq2f8y7n9-clink-2024.12.07-unstable-2026-09-11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c51ikxp87klm6209qckgwzda4x02jqb5-clink-2024.12.07-unstable-2026-09-11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gjljz3lnkkv80882jj01fpxh230wr40v-clink-2024.12.07-unstable-2026-09-11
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
