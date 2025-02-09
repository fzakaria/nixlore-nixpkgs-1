From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassette-framework: init at 0.2.0
Date: Sun, 09 Feb 2025 23:43:58 +0000
Message-ID: <380406.c2646658484@nixpkgs.nixlore.dev>
In-Reply-To: <380406@nixpkgs.nixlore.dev>
References: <380406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380406#issuecomment-2646658484
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> clang -std=c11 -O3 -D_POSIX_C_SOURCE=200809L -pedantic -pedantic-errors -Wall -Wextra -Wformat=2 -Wbad-function-cast -Wcast-align -Wdeclaration-after-statement -Wfloat-equal -Wlogical-op -Wmissing-declarations -Wmissing-include-dirs -Wmissing-prototypes -Wswitch -Wnested-externs -Wpointer-arith -Wredundant-decls -Wsequence-point -Wshadow -Wwrite-strings -Wstrict-prototypes -Wundef -Wunreachable-code -Wunused-but-set-parameter -fPIC -c src/str.c -o build/obj/str.o -Iinclude
       > warning: unknown warning option '-Wlogical-op'; did you mean '-Wlong-long'? [-Wunknown-warning-option]
       > 1 warning generated.
       > clang -shared -o build/lib/libcobj.so build/obj/book.o build/obj/color.o build/obj/dict.o build/obj/inputs.o build/obj/rand.o build/obj/ref.o build/obj/safe.o build/obj/seg.o build/obj/str.o
       > clang -std=c11 -O3 -D_POSIX_C_SOURCE=200809L -pedantic -pedantic-errors -Wall -Wextra -Wformat=2 -Wbad-function-cast -Wcast-align -Wdeclaration-after-statement -Wfloat-equal -Wlogical-op -Wmissing-declarations -Wmissing-include-dirs -Wmissing-prototypes -Wswitch -Wnested-externs -Wpointer-arith -Wredundant-decls -Wsequence-point -Wshadow -Wwrite-strings -Wstrict-prototypes -Wundef -Wunreachable-code -Wunused-but-set-parameter examples//book.c -o build/bin/book -Iinclude -Lbuild/lib -lcobj  -Wl,-rpath='$ORIGIN'/../lib
       > warning: unknown warning option '-Wlogical-op'; did you mean '-Wlong-long'? [-Wunknown-warning-option]
       > 1 warning generated.
       > ld: unknown option: -rpath=$ORIGIN/../lib
       > clang: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[1]: *** [makefile:47: build/bin/book] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-cassette-framework-0.2.0.drv-0/source/cobj'
       > make: *** [makefile:61: build] Error 2
```
