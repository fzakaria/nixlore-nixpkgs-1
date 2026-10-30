From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcporter: 0.15.0 -> 0.18.0
Date: Fri, 30 Oct 2026 07:18:03 +0000
Message-ID: <580164.c6517216951@nixpkgs.nixlore.dev>
In-Reply-To: <580164@nixpkgs.nixlore.dev>
References: <580164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580164#issuecomment-6517216951
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030071803.xYHPKhykUW3Veax3vZUN-yFSAWnacPnR7UD4q-ohToU@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580164`
Commit: [`6d566ec136716d6cea564485136d2ba4bbf8f2d7`](https://github.com/NixOS/nixpkgs/commit/6d566ec136716d6cea564485136d2ba4bbf8f2d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6d566ec136716d6cea564485136d2ba4bbf8f2d7..pull/580164/head))
Merge: [`01e8acaeb83b9d61f93334c7f35e97c865689aab`](https://github.com/NixOS/nixpkgs/commit/01e8acaeb83b9d61f93334c7f35e97c865689aab)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41018316583/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/152g63f4m682hqfp78c6xikgzpb7f7cl-mcporter-0.16.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/idad6bnmam8yi72isqnc8a90hqqjki11-mcporter-0.16.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mcporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mcporter

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mcporter
