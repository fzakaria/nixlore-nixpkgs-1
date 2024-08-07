From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.cudnn_9_3: init at 9.3.0.75
Date: Wed, 07 Aug 2024 14:28:17 +0000
Message-ID: <331942.c2273613712@nixpkgs.nixlore.dev>
In-Reply-To: <331942@nixpkgs.nixlore.dev>
References: <331942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331942#issuecomment-2273613712
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`torchaudio-bin` is failing with:
```
    libc.so.6 -> found: /nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib
setting RPATH to: /nix/store/iivis0jl44j7c9gf0kmvpsda5jahb4rn-python3.11-torch-2.3.1/lib/python3.11/site-packages/torch/lib:/nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib:/nix/store/kgmfgzb90h658xg0i7mxh9wgyx0nrqac-gcc-13.3.0-lib/lib:/nix/store/bsgyrh3yqdar3n9qx02sp40141frqsv2-gcc-13.3.0-libgcc/lib
auto-patchelf: 2 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libcudnn.so.8 wanted by /nix/store/iivis0jl44j7c9gf0kmvpsda5jahb4rn-python3.11-torch-2.3.1/lib/python3.11/site-packages/torch/lib/libtorch_python.so
error: auto-patchelf could not satisfy dependency libcudnn.so.8 wanted by /nix/store/iivis0jl44j7c9gf0kmvpsda5jahb4rn-python3.11-torch-2.3.1/lib/python3.11/site-packages/torch/lib/libtorch_cuda.so
auto-patchelf failed to find all the required dependencies.
```
