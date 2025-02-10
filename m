From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassette-framework: init at 0.2.0
Date: Mon, 10 Feb 2025 12:54:10 +0000
Message-ID: <380406.c2647904731@nixpkgs.nixlore.dev>
In-Reply-To: <380406@nixpkgs.nixlore.dev>
References: <380406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380406#issuecomment-2647904731
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
3 warnings generated.
clang -std=c11 -O3 -D_POSIX_C_SOURCE=200809L -pedantic -pedantic-errors -Wall -Wextra -Wformat=2 -Wbad-function-cast -Wcast-align -Wdeclaration>
warning: unknown warning option '-Wlogical-op'; did you mean '-Wlong-long'? [-Wunknown-warning-option]
1 warning generated.
clang -std=c11 -O3 -D_POSIX_C_SOURCE=200809L -pedantic -pedantic-errors -Wall -Wextra -Wformat=2 -Wbad-function-cast -Wcast-align -Wdeclaration>
warning: unknown warning option '-Wlogical-op'; did you mean '-Wlong-long'? [-Wunknown-warning-option]
1 warning generated.
clang -std=c11 -O3 -D_POSIX_C_SOURCE=200809L -pedantic -pedantic-errors -Wall -Wextra -Wformat=2 -Wbad-function-cast -Wcast-align -Wdeclaration>
warning: unknown warning option '-Wlogical-op'; did you mean '-Wlong-long'? [-Wunknown-warning-option]
1 warning generated.
clang -std=c11 -O3 -D_POSIX_C_SOURCE=200809L -pedantic -pedantic-errors -Wall -Wextra -Wformat=2 -Wbad-function-cast -Wcast-align -Wdeclaration>
warning: unknown warning option '-Wlogical-op'; did you mean '-Wlong-long'? [-Wunknown-warning-option]
1 warning generated.
clang -std=c11 -O3 -D_POSIX_C_SOURCE=200809L -pedantic -pedantic-errors -Wall -Wextra -Wformat=2 -Wbad-function-cast -Wcast-align -Wdeclaration>
warning: unknown warning option '-Wlogical-op'; did you mean '-Wlong-long'? [-Wunknown-warning-option]
src/seg.c:229:12: warning: implicit conversion from 'long long' to 'double' changes value from 9223372036854775807 to 9223372036854775808 [-Wim>
  229 |                         a = a > INT64_MAX / factor ? INT64_MAX : a * factor;
      |                                 ^~~~~~~~~ ~
/nix/store/ca250dchzidqi7a97zf3ldn1abcry2qy-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdint.h:94:26: note>
   94 | #define INT64_MAX        9223372036854775807LL
      |                          ^~~~~~~~~~~~~~~~~~~~~
src/seg.c:244:12: warning: implicit conversion from 'long long' to 'double' changes value from 9223372036854775807 to 9223372036854775808 [-Wim>
  244 |                         a = a < INT64_MAX / factor ? INT64_MAX : a * factor;
      |                                 ^~~~~~~~~ ~
/nix/store/ca250dchzidqi7a97zf3ldn1abcry2qy-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdint.h:94:26: note>
   94 | #define INT64_MAX        9223372036854775807LL
      |                          ^~~~~~~~~~~~~~~~~~~~~
3 warnings generated.
clang -std=c11 -O3 -D_POSIX_C_SOURCE=200809L -pedantic -pedantic-errors -Wall -Wextra -Wformat=2 -Wbad-function-cast -Wcast-align -Wdeclaration>
warning: unknown warning option '-Wlogical-op'; did you mean '-Wlong-long'? [-Wunknown-warning-option]
1 warning generated.
clang -shared -o build/lib/libcobj.so build/obj/book.o build/obj/color.o build/obj/dict.o build/obj/inputs.o build/obj/rand.o build/obj/ref.o b>
ld: unknown option: -Wl
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [makefile:41: lib] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-cassette-framework-0.2.0.drv-0/source/cobj'
make: *** [makefile:61: build] Error 2
```
