From: "voidptrr" <voidptrr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zls: 0.12 -> 0.13
Date: Wed, 19 Jun 2024 20:11:28 +0000
Message-ID: <320079.c2179402500@nixpkgs.nixlore.dev>
In-Reply-To: <320079@nixpkgs.nixlore.dev>
References: <320079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320079#issuecomment-2179402500
X-GitHub-Login: voidptrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the questinon, but I am getting this kind of error
```
error: builder for '/nix/store/wqa96vin6m26qp1msv6nm7rdk3ljhrdk-zig-0.12.0.drv' failed with exit code 2;
       last 10 log lines:
       > 1 error generated.
       > make[2]: *** [CMakeFiles/zigcpp.dir/build.make:76: CMakeFiles/zigcpp.dir/src/zig_llvm.cpp.o] Error 1
       > 1 error generated.
       > make[2]: *** [CMakeFiles/zigcpp.dir/build.make:118: CMakeFiles/zigcpp.dir/src/zig_clang_driver.cpp.o] Error 1
       > 1 error generated.
       > make[2]: *** [CMakeFiles/zigcpp.dir/build.make:104: CMakeFiles/zigcpp.dir/src/zig_clang.cpp.o] Error 1
       > 1 error generated.
       > make[2]: *** [CMakeFiles/zigcpp.dir/build.make:132: CMakeFiles/zigcpp.dir/src/zig_clang_cc1_main.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:91: CMakeFiles/zigcpp.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/wqa96vin6m26qp1msv6nm7rdk3ljhrdk-zig-0.12.0.drv'.
error: 1 dependencies of derivation '/nix/store/58hpimfszcz4a3mhs701rrddzbdi6vb8-zig-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8k9a0acvyn4kpmv5shiv7k1ma58didd0-zls-0.12.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/341dx3xfaas5isvyk2v3m3i84lq2pi1m-nix-shell-env.drv' failed to build
```
This is when zig v0.13 and zls v0.12 are used at the same time in a nix shell (using flakes) and I think this pr might fix it. 
Any update on when this will be merged? @0x5a4
