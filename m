From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: fix CUDA build
Date: Fri, 27 Jun 2025 15:50:45 +0000
Message-ID: <419750.c3013519264@nixpkgs.nixlore.dev>
In-Reply-To: <419750@nixpkgs.nixlore.dev>
References: <419750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419750#issuecomment-3013519264
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419750 --extra-nixpkgs-config '{
  allowUnfree = true;
  cudaSupport = true;
  cudaCapabilities = [ "8.9" ];
}'`
Commit: `e5d0d6ca5761a85effc2a4602ceff57070b1ff63`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.warp-lang
- python312Packages.warp-lang.dist
- python313Packages.warp-lang
- python313Packages.warp-lang.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.warp-lang
- python312Packages.warp-lang.dist
- python313Packages.warp-lang
- python313Packages.warp-lang.dist
