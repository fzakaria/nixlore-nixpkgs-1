From: "Dines97" <Dines97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Dlib_won=E2=80=99t_use_CUDA_without_setting_nixpkgs.config.?= =?utf-8?q?cudaSupport_to_true.?=
Date: Fri, 01 Mar 2024 12:10:31 +0000
Message-ID: <292532.c1973078447@nixpkgs.nixlore.dev>
In-Reply-To: <292532@nixpkgs.nixlore.dev>
References: <292532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292532#issuecomment-1973078447
X-GitHub-Login: Dines97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaving this here for history:
```console
➜  ~ nix log /nix/store/b2xy2q4p5kgrjk88gxyzvchqaq0knh2n-dlib-19.24.2
-- Could NOT find CUDA (missing: CUDA_INCLUDE_DIRS CUDA_CUDART_LIBRARY) (found suitable version "12.2", minimum required is "7.5")
-- Found CUDA, but CMake was unable to find the cuBLAS libraries that should be part of every basic CUDA install. Your CUDA install is somehow broken or incomplete. Since cuBLAS is required for dlib to use CUDA we won't use CUDA.
-- DID NOT FIND CUDA
-- Disabling CUDA support for dlib.  DLIB WILL NOT USE CUDA
```
