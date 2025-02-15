From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cudaPackages.tensorrt
Date: Sat, 15 Feb 2025 12:32:11 +0000
Message-ID: <382169.c2660900073@nixpkgs.nixlore.dev>
In-Reply-To: <382169@nixpkgs.nixlore.dev>
References: <382169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382169#issuecomment-2660900073
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting this explanation:
```
nixpkgs on  master [!]
❯ export NIXPKGS_ALLOW_UNFREE=1
nixpkgs on  master [!]
❯ nix build --impure github:nixos/nixpkgs#cudaPackages.tensorrt
error: builder for '/nix/store/0ddqs11dfn8q57lpjl0h4vxbbpraa6kv-TensorRT-10.3.0.26.Linux.x86_64-gnu.cuda-12.5.tar.gz.drv' failed with exit code 1;
       last 13 log lines:
       >
       > ***
       > To use the TensorRT derivation, you must join the NVIDIA Developer Program and
       > download the 10.3.0.26 TAR package for CUDA 12.4 from
       > https://developer.nvidia.com/tensorrt.
       >
       > Once you have downloaded the file, add it to the store with the following
       > command, and try building this derivation again.
       >
       > $ nix-store --add-fixed sha256 TensorRT-10.3.0.26.Linux.x86_64-gnu.cuda-12.5.tar.gz
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/0ddqs11dfn8q57lpjl0h4vxbbpraa6kv-TensorRT-10.3.0.26.Linux.x86_64-gnu.cuda-12.5.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/5fy8rx031ij42ilhwibg6a00kjmdg5sn-tensorrt-10.3.0.26.drv' failed to build
nixpkgs on  master [!]
```

Did you follow this step?
