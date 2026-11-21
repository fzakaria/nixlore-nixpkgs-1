From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.prometheus: 13.2.5 -> 13.3.2
Date: Sat, 21 Nov 2026 23:20:38 +0000
Message-ID: <591146.c7070809986@nixpkgs.nixlore.dev>
In-Reply-To: <591146@nixpkgs.nixlore.dev>
References: <591146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591146#issuecomment-7070809986
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121232038.IHeg_RaeJ2nDXqqfc_7Cz06TCO-8hPDU-6NVf_Gf7Ko@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591146`
Commit: [`c3fd97e7cafc5ab19d6d64d14e6339f2b020c0ac`](https://github.com/NixOS/nixpkgs/commit/c3fd97e7cafc5ab19d6d64d14e6339f2b020c0ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c3fd97e7cafc5ab19d6d64d14e6339f2b020c0ac..pull/591146/head))
Merge: [`12677a74fc812be1b3a4f119236599951c15ccf2`](https://github.com/NixOS/nixpkgs/commit/12677a74fc812be1b3a4f119236599951c15ccf2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44960558748/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zh42bz57rhgdic1rpb31fg23xjkq4rl5-prometheus-13.2.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7ns1jag2n45kwfsnrzvvpykc0x5f29ki-prometheus-13.2.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qhp0a7q1f7xsv2zg50q6v89p8hji73ck-prometheus-13.2.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.prometheus

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.prometheus

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafanaPlugins.prometheus
