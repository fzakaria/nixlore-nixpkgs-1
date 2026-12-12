From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fastcrw, josh, rbw, seaweedfs-vector, seaweedfs-volume, seaweedfs-worker: allow local networking on darwin
Date: Sat, 12 Dec 2026 14:53:54 +0000
Message-ID: <601001.c7653658256@nixpkgs.nixlore.dev>
In-Reply-To: <601001@nixpkgs.nixlore.dev>
References: <601001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601001#issuecomment-7653658256
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601001`
Commit: [`e08be4c9db72ea7eb14b80253ddaa64a6e6295a9`](https://github.com/NixOS/nixpkgs/commit/e08be4c9db72ea7eb14b80253ddaa64a6e6295a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e08be4c9db72ea7eb14b80253ddaa64a6e6295a9..pull/601001/head))
Merge: [`4e897ecf47f36c8170dcfaea611031f0d113b4f5`](https://github.com/NixOS/nixpkgs/commit/4e897ecf47f36c8170dcfaea611031f0d113b4f5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48941692501/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4g20f28wx6fbvnfbyfz01n7q4jarg4s2-josh-26.08.28 \
  /nix/store/mxgy9b7biakyhl3w255pdbc6l2q09fsa-seaweedfs-volume-4.55 \
  /nix/store/vm2fv47wyzrqx98azsd4bkj3pjrb7zz3-fastcrw-0.49.5 \
  /nix/store/39i2wayp6mih2hnq101y9ilbwzczclga-seaweedfs-vector-4.55 \
  /nix/store/6hpqy3lh8n5sc9i710pn5axnlqr96mdq-seaweedfs-worker-4.55 \
  /nix/store/nik4k5pimwlaa8vjykpghrpwfyvcl5hc-rbw-1.20.0
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- fastcrw
- josh
- rbw
- seaweedfs-vector
- seaweedfs-volume
- seaweedfs-worker
