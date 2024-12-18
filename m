From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: remove `_IMPORT_PREFIX` replacements for `clang`
Date: Wed, 18 Dec 2024 01:22:59 +0000
Message-ID: <366029.c2550071214@nixpkgs.nixlore.dev>
In-Reply-To: <366029@nixpkgs.nixlore.dev>
References: <366029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366029#issuecomment-2550071214
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`llvmPackages_12.tblgen`, `llvmPackages_13.tblgen`, and `llvmPackages_14.tblgen` fail with another error before ever getting to this spot:

```
CMake Error: cannot write to file "/build/llvm-tblgen-src-12.0.1/llvm/build/lib/cmake/mlir/MLIRTargets.cmake": Permission denied
```

This PR doesn't introduce that error, but it doesn't fix it either.
