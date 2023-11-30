From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building TensorFlow with CUDA but without NCCL
Date: Thu, 30 Nov 2023 01:08:31 +0000
Message-ID: <271077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271077
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The TensorFlow package is [hardcoded](https://github.com/NixOS/nixpkgs/blob/59f9784c4291f950edaeb5a7ee9ebc3d86ef431b/pkgs/development/python-modules/tensorflow/default.nix#L335) to use NCCL when CUDA is enabled. On platforms without NCCL, however, such as NVIDIA Jetson devices (support for which is upcoming in #256324), this makes building TensorFlow impossible.

It'd be great if NCCL support in TensorFlow could be turned off while CUDA is enabled.

@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271077
