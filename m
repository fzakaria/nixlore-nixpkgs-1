From: "dansbandit" <dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocrodjvu: init at 0.13.2
Date: Sat, 30 Dec 2023 21:44:34 +0000
Message-ID: <277773.c1872612505@nixpkgs.nixlore.dev>
In-Reply-To: <277773@nixpkgs.nixlore.dev>
References: <277773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277773#issuecomment-1872612505
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/ylri3gavdar4jhyxxvh8br152ih17mbj-gocr-0.52.drv' failed with exit code 2;
       last 10 log lines:
       > #    -rm -f libPgm2asc.a
       > ar cru libPgm2asc.a pgm2asc.o box.o database.o detect.o barcode.o lines.o list.o ocr0.o ocr0n.o ocr1.o otsu.o output.o pixel.o unicode.o remove.o pnm.o pcx.o progress.o job.o
       > ranlib libPgm2asc.a
       > # .o must be build with -fPIC too (Aug2010 JS)
       > clang -g -O2  -I../include -DHAVE_CONFIG_H -fPIC -shared -Wl,-hlibPgm2asc.0.52.so -o libPgm2asc.0.52.so pgm2asc.c box.c database.c detect.c barcode.c lines.c list.c ocr0.c ocr0n.c ocr1.c otsu.c output.c pixel.c unicode.c remove.c pnm.c pcx.c progress.c job.c
       > ld: unknown option: -hlibPgm2asc.0.52.so
       > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[1]: *** [Makefile:98: libPgm2asc.0.52.so] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-gocr-0.52.drv-1/gocr-0.52/src'
       > make: *** [Makefile:79: libs] Error 2
       For full logs, run 'nix log /nix/store/ylri3gavdar4jhyxxvh8br152ih17mbj-gocr-0.52.drv'.
error: 1 dependencies of derivation '/nix/store/ca6kjf058i2q6l17qrgnwhz52kywxb8i-python3.10-ocrodjvu-0.13.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yxlzifxphdqjglkg6pcj8bbf01z707kj-python3.11-ocrodjvu-0.13.drv' failed to build
error: 2 dependencies of derivation '/nix/store/xg2b90vvxl3xi0rbf0svlyi6sw1xw6n6-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/277773

4 packages failed to build:
python310Packages.ocrodjvu python310Packages.ocrodjvu.dist python311Packages.ocrodjvu python311Packages.ocrodjvu.dist

error: build log of '/nix/store/ca6kjf058i2q6l17qrgnwhz52kywxb8i-python3.10-ocrodjvu-0.13.drv^*' is not available
error: build log of '/nix/store/z2mj8azivpv2p5m3nb0hzjh96kmk9q08-python3.10-ocrodjvu-0.13' is not available
error: build log of '/nix/store/ca6kjf058i2q6l17qrgnwhz52kywxb8i-python3.10-ocrodjvu-0.13.drv^*' is not available
error: build log of '/nix/store/32xg5hyna1g4r1xcy4vf2sygw3bkdhg9-python3.10-ocrodjvu-0.13-dist' is not available
error: build log of '/nix/store/yxlzifxphdqjglkg6pcj8bbf01z707kj-python3.11-ocrodjvu-0.13.drv^*' is not available
error: build log of '/nix/store/47na713m2kxdmypk71b2fb1jgjs7zvzh-python3.11-ocrodjvu-0.13' is not available
error: build log of '/nix/store/yxlzifxphdqjglkg6pcj8bbf01z707kj-python3.11-ocrodjvu-0.13.drv^*' is not available
error: build log of '/nix/store/1rdazqgn9h6nh7h2lr63gx3andsslj50-python3.11-ocrodjvu-0.13-dist' is not available
```
Result of `nixpkgs-review pr 277773` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.ocrodjvu
- python310Packages.ocrodjvu.dist
- python311Packages.ocrodjvu
- python311Packages.ocrodjvu.dist
