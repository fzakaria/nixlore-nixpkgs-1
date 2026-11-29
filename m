From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] telegram-mac-bin: init at 13.4.0.283679
Date: Sun, 29 Nov 2026 00:01:25 +0000
Message-ID: <403243.c7247819168@nixpkgs.nixlore.dev>
In-Reply-To: <403243@nixpkgs.nixlore.dev>
References: <403243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403243#issuecomment-7247819168
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 403243`
Commit: [`dc7a0112e7866c6fc3aa544a4488ec2c2a42efc6`](https://github.com/NixOS/nixpkgs/commit/dc7a0112e7866c6fc3aa544a4488ec2c2a42efc6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc7a0112e7866c6fc3aa544a4488ec2c2a42efc6..pull/403243/head))
Merge: [`6239babf4cfa61111a33a9961ef6f6d64abf2e83`](https://github.com/NixOS/nixpkgs/commit/6239babf4cfa61111a33a9961ef6f6d64abf2e83)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46203915387/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/77x09c3wjadviq4wknw3bp76i5g4jnyi-telegram-mac-bin-13.2.0.283494
```
---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- telegram-mac-bin
