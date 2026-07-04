From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highctidh: init at 1.0.2025051200
Date: Sat, 04 Jul 2026 15:24:57 +0000
Message-ID: <394284.c4882729668@nixpkgs.nixlore.dev>
In-Reply-To: <394284@nixpkgs.nixlore.dev>
References: <394284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394284#issuecomment-4882729668
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this here, @ioerror
```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
these 2 derivations will be built:
  /nix/store/allj0m4a3g3cjak9ni79q4gmv4f68bsg-libhighctidh_511-1.0.2025051200.drv
  /nix/store/qyf6a0avnrbxrkq5a2biarzprpppxi2g-libhighctidh_2048-1.0.2025051200.drv
building '/nix/store/qyf6a0avnrbxrkq5a2biarzprpppxi2g-libhighctidh_2048-1.0.2025051200.drv'...
building '/nix/store/allj0m4a3g3cjak9ni79q4gmv4f68bsg-libhighctidh_511-1.0.2025051200.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/sg4zhga4cx4p01q0f3ia5zfbhzwshss9-highctidh
Running phase: unpackPhase
unpacking source archive /nix/store/sg4zhga4cx4p01q0f3ia5zfbhzwshss9-highctidh
source root is highctidh/src
source root is highctidh/src
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: patchPhase
Running phase: configurePhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/bash libhighctidh_2048.so
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/bash libhighctidh_511.so
gcc -fpie -fPIC -Wall -Wextra -pedantic -O2 -fwrapv -DGETRANDOM -Werror -DPLATFORM=x86_64 -DPLATFORM_SIZE=64 -Wformat -Werror=format-security -D_FORTIFY_SOURCE=2 -fstack-protector-strong -DHIGHCTIDH_PORTABLE=1 -D__x86_64__ -Wl,-z,noexecstack -Wl,-z,relro -Wl,-z,now -Wl,-Bsymbolic-functions -Wl,--reduce-memory-overheads -Wl,--no-keep-memory -fpie -fPIC -Wall -Wextra -pedantic -O2 -fwrapv -DGETRANDOM -Werror -DPLATFORM=x86_64 -DPLATFORM_SIZE=64 -Wformat -Werror=format-security -D_FORTIFY_SOURCE=2 -fstack-protector-strong -DHIGHCTIDH_PORTABLE=1 -D__x86_64__ -Wl,-z,noexecstack -Wl,-z,relro -Wl,-z,now -Wl,-Bsymbolic-functions -Wl,--reduce-memory-overheads -Wl,--no-keep-memory -c fiat_p2048.c -o fiat_p2048.o
gcc -fpie -fPIC -Wall -Wextra -pedantic -O2 -fwrapv -DGETRANDOM -Werror -DPLATFORM=x86_64 -DPLATFORM_SIZE=64 -Wformat -Werror=format-security -D_FORTIFY_SOURCE=2 -fstack-protector-strong -DHIGHCTIDH_PORTABLE=1 -D__x86_64__ -Wl,-z,noexecstack -Wl,-z,relro -Wl,-z,now -Wl,-Bsymbolic-functions -Wl,--reduce-memory-overheads -Wl,--no-keep-memory -fpie -fPIC -Wall -Wextra -pedantic -O2 -fwrapv -DGETRANDOM -Werror -DPLATFORM=x86_64 -DPLATFORM_SIZE=64 -Wformat -Werror=format-security -D_FORTIFY_SOURCE=2 -fstack-protector-strong -DHIGHCTIDH_PORTABLE=1 -D__x86_64__ -Wl,-z,noexecstack -Wl,-z,relro -Wl,-z,now -Wl,-Bsymbolic-functions -Wl,--reduce-memory-overheads -Wl,--no-keep-memory -c fiat_p511.c -o fiat_p511.o
gcc -fpie -fPIC -Wall -Wextra -pedantic -O2 -fwrapv -DGETRANDOM -Werror -DPLATFORM=x86_64 -DPLATFORM_SIZE=64 -Wformat -Werror=format-security -D_FORTIFY_SOURCE=2 -fstack-protector-strong -DHIGHCTIDH_PORTABLE=1 -D__x86_64__ -Wl,-z,noexecstack -Wl,-z,relro -Wl,-z,now -Wl,-Bsymbolic-functions -Wl,--reduce-memory-overheads -Wl,--no-keep-memory -fpie -fPIC -Wall -Wextra -pedantic -O2 -fwrapv -DGETRANDOM -Werror -DPLATFORM=x86_64 -DPLATFORM_SIZE=64 -Wformat -Werror=format-security -D_FORTIFY_SOURCE=2 -fstack-protector-strong -DHIGHCTIDH_PORTABLE=1 -D__x86_64__ -Wl,-z,noexecstack -Wl,-z,relro -Wl,-z,now -Wl,-Bsymbolic-functions -Wl,--reduce-memory-overheads -Wl,--no-keep-memory -DBITS=511 -D'NAMESPACEBITS(x)=highctidh_511_##x' -D'NAMESPACEGENERIC(x)=highctidh_##x' \
-c fp2fiat.c -o fp2fiat511.o
gcc -fpie -fPIC -Wall -Wextra -pedantic -O2 -fwrapv -DGETRANDOM -Werror -DPLATFORM=x86_64 -DPLATFORM_SIZE=64 -Wformat -Werror=format-security -D_FORTIFY_SOURCE=2 -fstack-protector-strong -DHIGHCTIDH_PORTABLE=1 -D__x86_64__ -Wl,-z,noexecstack -Wl,-z,relro -Wl,-z,now -Wl,-Bsymbolic-functions -Wl,--reduce-memory-overheads -Wl,--no-keep-memory -DBITS=511 -D'NAMESPACEBITS(x)=highctidh_511_##x' -D'NAMESPACEGENERIC(x)=highctidh_##x' \
        -fpie -fPIC -Wall -Wextra -pedantic -O2 -fwrapv -DGETRANDOM -Werror -DPLATFORM=x86_64 -DPLATFORM_SIZE=64 -Wformat -Werror=format-security -D_FORTIFY_SOURCE=2 -fstack-protector-strong -DHIGHCTIDH_PORTABLE=1 -D__x86_64__ \
        -c fp_inv511.c
gcc -fpie -fPIC -Wall -Wextra -pedantic -O2 -fwrapv -DGETRANDOM -Werror -DPLATFORM=x86_64 -DPLATFORM_SIZE=64 -Wformat -Werror=format-security -D_FORTIFY_SOURCE=2 -fstack-protector-strong -DHIGHCTIDH_PORTABLE=1 -D__x86_64__ -Wl,-z,noexecstack -Wl,-z,relro -Wl,-z,now -Wl,-Bsymbolic-functions -Wl,--reduce-memory-overheads -Wl,--no-keep-memory -DBITS=511 -D'NAMESPACEBITS(x)=highctidh_511_##x' -D'NAMESPACEGENERIC(x)=highctidh_##x' \
        -fpie -fPIC -Wall -Wextra -pedantic -O2 -fwrapv -DGETRANDOM -Werror -DPLATFORM=x86_64 -DPLATFORM_SIZE=64 -Wformat -Werror=format-security -D_FORTIFY_SOURCE=2 -fstack-protector-strong -DHIGHCTIDH_PORTABLE=1 -D__x86_64__ \
        -c fp_sqrt511.c
gcc -fpie -fPIC -Wall -Wextra -pedantic -O2 -fwrapv -DGETRANDOM -Werror -DPLATFORM=x86_64 -DPLATFORM_SIZE=64 -Wformat -Werror=format-security -D_FORTIFY_SOURCE=2 -fstack-protector-strong -DHIGHCTIDH_PORTABLE=1 -D__x86_64__ -Wl,-z,noexecstack -Wl,-z,relro -Wl,-z,now -Wl,-Bsymbolic-functions -Wl,--reduce-memory-overheads -Wl,--no-keep-memory -DBITS=511 -D'NAMESPACEBITS(x)=highctidh_511_##x' -D'NAMESPACEGENERIC(x)=highctidh_##x' \
        -fpie -fPIC -Wall -Wextra -pedantic -O2 -fwrapv -DGETRANDOM -Werror -DPLATFORM=x86_64 -DPLATFORM_SIZE=64 -Wformat -Werror=format-security -D_FORTIFY_SOURCE=2 -fstack-protector-strong -DHIGHCTIDH_PORTABLE=1 -D__x86_64__ \
        -c primes511.c
gcc -fpie -fPIC -Wall -Wextra -pedantic -O2 -fwrapv -DGETRANDOM -Werror -DPLATFORM=x86_64 -DPLATFORM_SIZE=64 -Wformat -Werror=format-security -D_FORTIFY_SOURCE=2 -fstack-protector-strong -DHIGHCTIDH_PORTABLE=1 -D__x86_64__ -Wl,-z,noexecstack -Wl,-z,relro -Wl,-z,now -Wl,-Bsymbolic-functions -Wl,--reduce-memory-overheads -Wl,--no-keep-memory -DBITS=511 -D'NAMESPACEBITS(x)=highctidh_511_##x' -D'NAMESPACEGENERIC(x)=highctidh_##x' \
        -fpie -fPIC -Wall -Wextra -pedantic -O2 -fwrapv -DGETRANDOM -Werror -DPLATFORM=x86_64 -DPLATFORM_SIZE=64 -Wformat -Werror=format-security -D_FORTIFY_SOURCE=2 -fstack-protector-strong -DHIGHCTIDH_PORTABLE=1 -D__x86_64__ \
        -o poly511.o -c poly.c
poly.c: In function 'highctidh_511_poly_mul_selfreciprocal.part.0':
<command-line>: error: '<unknown>' may be used uninitialized [-Werror=maybe-uninitialized]
poly_namespace.h:9:33: note: in expansion of macro 'NAMESPACEBITS'
    9 | #define poly_mul_selfreciprocal NAMESPACEBITS(poly_mul_selfreciprocal)
      |                                 ^~~~~~~~~~~~~
poly.c:484:5: note: in expansion of macro 'poly_mul_selfreciprocal'
  484 |     poly_mul_selfreciprocal(c0,a0,len0,b0,len0);
      |     ^~~~~~~~~~~~~~~~~~~~~~~
<command-line>: note: by argument 2 of type 'const highctidh_511_fp *' to 'highctidh_511_poly_mul_selfreciprocal' declared here
poly_namespace.h:9:33: note: in expansion of macro 'NAMESPACEBITS'
    9 | #define poly_mul_selfreciprocal NAMESPACEBITS(poly_mul_selfreciprocal)
      |                                 ^~~~~~~~~~~~~
poly.c:389:6: note: in expansion of macro 'poly_mul_selfreciprocal'
  389 | void poly_mul_selfreciprocal(fp *c,const fp *a,long long alen,const fp *b,long long blen)
      |      ^~~~~~~~~~~~~~~~~~~~~~~
<command-line>: error: '<unknown>' may be used uninitialized [-Werror=maybe-uninitialized]
poly_namespace.h:9:33: note: in expansion of macro 'NAMESPACEBITS'
    9 | #define poly_mul_selfreciprocal NAMESPACEBITS(poly_mul_selfreciprocal)
      |                                 ^~~~~~~~~~~~~
poly.c:484:5: note: in expansion of macro 'poly_mul_selfreciprocal'
  484 |     poly_mul_selfreciprocal(c0,a0,len0,b0,len0);
      |     ^~~~~~~~~~~~~~~~~~~~~~~
<command-line>: note: by argument 4 of type 'const highctidh_511_fp *' to 'highctidh_511_poly_mul_selfreciprocal' declared here
poly_namespace.h:9:33: note: in expansion of macro 'NAMESPACEBITS'
    9 | #define poly_mul_selfreciprocal NAMESPACEBITS(poly_mul_selfreciprocal)
      |                                 ^~~~~~~~~~~~~
poly.c:389:6: note: in expansion of macro 'poly_mul_selfreciprocal'
  389 | void poly_mul_selfreciprocal(fp *c,const fp *a,long long alen,const fp *b,long long blen)
      |      ^~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make: *** [GNUmakefile:798: poly511.o] Error 1
error: Cannot build '/nix/store/allj0m4a3g3cjak9ni79q4gmv4f68bsg-libhighctidh_511-1.0.2025051200.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/j54ddbvi5pyw43n5zd4ppcgx7674lgki-libhighctidh_511-1.0.2025051200
       Last 25 log lines:
       >   484 |     poly_mul_selfreciprocal(c0,a0,len0,b0,len0);
       >       |     ^~~~~~~~~~~~~~~~~~~~~~~
       > <command-line>: note: by argument 2 of type 'const highctidh_511_fp *' to 'highctidh_511_poly_mul_selfreciprocal' declared here
       > poly_namespace.h:9:33: note: in expansion of macro 'NAMESPACEBITS'
       >     9 | #define poly_mul_selfreciprocal NAMESPACEBITS(poly_mul_selfreciprocal)
       >       |                                 ^~~~~~~~~~~~~
       > poly.c:389:6: note: in expansion of macro 'poly_mul_selfreciprocal'
       >   389 | void poly_mul_selfreciprocal(fp *c,const fp *a,long long alen,const fp *b,long long blen)
       >       |      ^~~~~~~~~~~~~~~~~~~~~~~
       > <command-line>: error: '<unknown>' may be used uninitialized [-Werror=maybe-uninitialized]
       > poly_namespace.h:9:33: note: in expansion of macro 'NAMESPACEBITS'
       >     9 | #define poly_mul_selfreciprocal NAMESPACEBITS(poly_mul_selfreciprocal)
       >       |                                 ^~~~~~~~~~~~~
       > poly.c:484:5: note: in expansion of macro 'poly_mul_selfreciprocal'
       >   484 |     poly_mul_selfreciprocal(c0,a0,len0,b0,len0);
       >       |     ^~~~~~~~~~~~~~~~~~~~~~~
       > <command-line>: note: by argument 4 of type 'const highctidh_511_fp *' to 'highctidh_511_poly_mul_selfreciprocal' declared here
       > poly_namespace.h:9:33: note: in expansion of macro 'NAMESPACEBITS'
       >     9 | #define poly_mul_selfreciprocal NAMESPACEBITS(poly_mul_selfreciprocal)
       >       |                                 ^~~~~~~~~~~~~
       > poly.c:389:6: note: in expansion of macro 'poly_mul_selfreciprocal'
       >   389 | void poly_mul_selfreciprocal(fp *c,const fp *a,long long alen,const fp *b,long long blen)
       >       |      ^~~~~~~~~~~~~~~~~~~~~~~
       > cc1: all warnings being treated as errors
       > make: *** [GNUmakefile:798: poly511.o] Error 1
       For full logs, run:
         nix log /nix/store/allj0m4a3g3cjak9ni79q4gmv4f68bsg-libhighctidh_511-1.0.2025051200.drv

error: build of '/nix/store/allj0m4a3g3cjak9ni79q4gmv4f68bsg-libhighctidh_511-1.0.2025051200.drv', '/nix/store/qyf6a0avnrbxrkq5a2biarzprpppxi2g-libhighctidh_2048-1.0.2025051200.drv' failed
```
