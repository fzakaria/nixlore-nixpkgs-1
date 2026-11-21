From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.docker.docker: 0.18.0 -> 0.19.2
Date: Sat, 21 Nov 2026 22:23:08 +0000
Message-ID: <591290.c7070143748@nixpkgs.nixlore.dev>
In-Reply-To: <591290@nixpkgs.nixlore.dev>
References: <591290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591290#issuecomment-7070143748
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121222308.T0uaYfPD7sT1X50b9OzYm7rLqQ3-nVlIubtIrx1mDFE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591290`
Commit: [`c62a91be3b75519fb1bfbd3ae18036848fa01b64`](https://github.com/NixOS/nixpkgs/commit/c62a91be3b75519fb1bfbd3ae18036848fa01b64) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c62a91be3b75519fb1bfbd3ae18036848fa01b64..pull/591290/head))
Merge: [`71a6088901d6cb59ee7c345baa91b7b819868f98`](https://github.com/NixOS/nixpkgs/commit/71a6088901d6cb59ee7c345baa91b7b819868f98)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44955825935/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q1nggq3q4rs6rqmq83b01nr78zh9kf9w-vscode-extension-docker-docker-0.19.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/16m3cdg9g7yk5a44kdal64flvc9y60hi-vscode-extension-docker-docker-0.19.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7qfinh5qzap37q17fm954sjy9x1g8hzv-vscode-extension-docker-docker-0.19.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.docker.docker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.docker.docker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.docker.docker
