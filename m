From: "askaramirov" <askaramirov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vulkan-validation-layers
Date: Thu, 15 Aug 2024 15:12:31 +0000
Message-ID: <334822.c2291496052@nixpkgs.nixlore.dev>
In-Reply-To: <334822@nixpkgs.nixlore.dev>
References: <334822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334822#issuecomment-2291496052
X-GitHub-Login: askaramirov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
error: builder for '/nix/store/45k0fjdy7p87z7kkqcpwf62mcdcm728z-vulkan-validation-layers-1.3.283.0.drv' failed with exit code 2;
       last 10 log lines:
       >                  from /build/source/layers/./state_tracker/cmd_buffer_state.h:24,
       >                  from /build/source/layers/./best_practices/best_practices_validation.h:24,
       >                  from /build/source/layers/best_practices/bp_synchronization.cpp:20:
       > /build/source/layers/./utils/shader_utils.h:28:10: fatal error: spirv-tools/libspirv.h: No such file or directory
       >    28 | #include <spirv-tools/libspirv.h>
       >       |          ^~~~~~~~~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [layers/CMakeFiles/vvl.dir/build.make:272: layers/CMakeFiles/vvl.dir/best_practices/bp_synchronization.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:162: layers/CMakeFiles/vvl.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/45k0fjdy7p87z7kkqcpwf62mcdcm728z-vulkan-validation-layers-1.3.283.0.drv'.
error: 1 dependencies of derivation '/nix/store/d6vqlnmpv1w6q688i2v3gxkbrfjn2yav-nixVulkanIntel.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dr6fh2lih5ghm9qi10ikn8ld9gw5fba4-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r44qfrd3kww6v6wvj179r8bai6dfy5hz-nixos-system-host-zeph.drv' failed to build
```
