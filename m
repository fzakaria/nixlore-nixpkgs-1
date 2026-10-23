From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grml-zsh-config: 0.20.1 -> 0.21.1
Date: Fri, 23 Oct 2026 02:28:46 +0000
Message-ID: <559341.c6355937149@nixpkgs.nixlore.dev>
In-Reply-To: <559341@nixpkgs.nixlore.dev>
References: <559341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559341#issuecomment-6355937149
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023022846.8baM79_UP2NYXmiv9kvstBmCEXHqDS59ysRQdDcua0E@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559341`
Commit: [`2221354938a3e068d7df997df9e6a66b73e45bda`](https://github.com/NixOS/nixpkgs/commit/2221354938a3e068d7df997df9e6a66b73e45bda) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2221354938a3e068d7df997df9e6a66b73e45bda..pull/559341/head))
Merge: [`49b640c9296f31cd5a2fa82d9bb33a41b4ca811d`](https://github.com/NixOS/nixpkgs/commit/49b640c9296f31cd5a2fa82d9bb33a41b4ca811d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39889399118/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m04r65963y2flsai2pyldx725h40ahqy-grml-zsh-config-0.20.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/phqbmwckpl2zyjlfzs7l5q6a38zvdqj8-grml-zsh-config-0.20.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6yvh6gzfaz2w4n25vqnbkwz0hwlyylwv-grml-zsh-config-0.20.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grml-zsh-config

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grml-zsh-config

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grml-zsh-config
