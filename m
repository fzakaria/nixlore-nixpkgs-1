From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] openimageio: 2.5.16.0 -> 3.0.5.0
Date: Wed, 23 Apr 2025 15:05:53 +0000
Message-ID: <401089.c2824626375@nixpkgs.nixlore.dev>
In-Reply-To: <401089@nixpkgs.nixlore.dev>
References: <401089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401089#issuecomment-2824626375
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 401089`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gpupad

  :white_check_mark: 22 packages built:

- blender
- blender-hip
- blendfarm
- embree
- embree2
- materialx (python312Packages.materialx)
- meshlab
- meshlab-unstable
- openimageio
- openimageio.bin
- openimageio.dev
- openimageio.doc
- openimageio_2
- openimageio_2.bin
- openimageio_2.dev
- openimageio_2.doc
- openusd
- osl
- python312Packages.openusd
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python313Packages.materialx
- python313Packages.openusd

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- blender

  :white_check_mark: 15 packages built:

- embree
- materialx (python312Packages.materialx)
- openimageio
- openimageio.bin
- openimageio.dev
- openimageio.doc
- openimageio_2
- openimageio_2.bin
- openimageio_2.dev
- openimageio_2.doc
- openusd
- osl
- python312Packages.openusd
- python313Packages.materialx
- python313Packages.openusd

---

[gpupad has been broken for a while](https://hydra.nixos.org/search?query=gpupad) (#401129), should not blocked this PR.
