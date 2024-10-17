From: "YaroKasear" <YaroKasear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: r-ragg-1.3.2
Date: Thu, 17 Oct 2024 15:56:40 +0000
Message-ID: <349313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349313
X-GitHub-Login: YaroKasear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Update to current nixpkgs-unstable as of 10-17-24.
2. Enable rstudio-server with tidyverse package.
3. Watch the build fail.

### Build log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/3w5mxpxpk0nid7l3vahdscvc6k3m08qx-ragg_1.3.2.tar.gz
source root is ragg
setting SOURCE_DATE_EPOCH to timestamp 1715756402 of file ragg/MD5
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
* installing *source* package 'ragg' ...
** package 'ragg' successfully unpacked and MD5 sums checked
** using staged installation
Found pkg-config cflags and libs!
Using PKG_CFLAGS=-I/nix/store/hl14fvf6jpfv30j4p8hqgzqpmrmx2m7b-freetype-2.13.3-dev/include/freetype2 -I/nix/store/yx2b89zg25dcj6q1rsfpk3zwnb4bxy3a-libpng-apng-1.6.43-dev/include/libpng16 -I/nix/store/r6i6hz4x08i63gmp5r6mrl1sf4mvq516-libtiff-4.7.0-dev/include -I/nix/store/p9jzk1lx5srmk3ygm9ba0vwlr1x5l7j2-libjpeg-turbo-3.0.3-dev/include
Using PKG_LIBS=-L/nix/store/lfpg1k4nxpms35czil5j008s4na6qw0c-freetype-2.13.3/lib -L/nix/store/4z21lw9vsbwir6zcpfrd9xvcrwdfzqk6-libpng-apng-1.6.43/lib -L/nix/store/4xcrark29vwnliglbkqx30x3k3capjfl-libtiff-4.7.0/lib -L/nix/store/sil9hbh5dxidwh3p6wpv77x93yfr99lc-libjpeg-turbo-3.0.3/lib -lfreetype -lpng16 -ltiff -ljpeg
** libs
using C++ compiler: 'g++ (GCC) 13.3.0'
/nix/store/vh9fsdhgxcnab2qk7vdp2palkkn6j3cp-gcc-wrapper-13.3.0/bin/c++ -std=gnu++17 -I"/nix/store/24ddr6bw9wks1qy4n9yi4vq13mxzkj4l-R-4.4.1/lib/R/include" -DNDEBUG -I./agg/include -I/nix/store/hl14fvf6jpfv30j4p8hqgzqpmrmx2m7b-freetype-2.13.3-dev/include/freetype2 -I/nix/store/yx2b89zg25dcj6q1rsfpk3zwnb4bxy3a-libpng-apng-1.6.43-dev/include/libpng16 -I/nix/store/r6i6hz4x08i63gmp5r6mrl1sf4mvq516-libtiff-4.7.0-dev/include -I/nix/store/p9jzk1lx5srmk3ygm9ba0vwlr1x5l7j2-libjpeg-turbo-3.0.3-dev/include -I'/nix/store/220r2bffnwz8f8q5hjxjaj8iji9akqbc-r-systemfonts-1.1.0/library/systemfonts/include' -I'/nix/store/i1mbi20bhrh426g2v69i15c0i5fh73vk-r-textshaping-0.4.0/library/textshaping/include'     -fpic  -g -O2   -c capture_dev.cpp -o capture_dev.o
/nix/store/vh9fsdhgxcnab2qk7vdp2palkkn6j3cp-gcc-wrapper-13.3.0/bin/c++ -std=gnu++17 -I"/nix/store/24ddr6bw9wks1qy4n9yi4vq13mxzkj4l-R-4.4.1/lib/R/include" -DNDEBUG -I./agg/include -I/nix/store/hl14fvf6jpfv30j4p8hqgzqpmrmx2m7b-freetype-2.13.3-dev/include/freetype2 -I/nix/store/yx2b89zg25dcj6q1rsfpk3zwnb4bxy3a-libpng-apng-1.6.43-dev/include/libpng16 -I/nix/store/r6i6hz4x08i63gmp5r6mrl1sf4mvq516-libtiff-4.7.0-dev/include -I/nix/store/p9jzk1lx5srmk3ygm9ba0vwlr1x5l7j2-libjpeg-turbo-3.0.3-dev/include -I'/nix/store/220r2bffnwz8f8q5hjxjaj8iji9akqbc-r-systemfonts-1.1.0/library/systemfonts/include' -I'/nix/store/i1mbi20bhrh426g2v69i15c0i5fh73vk-r-textshaping-0.4.0/library/textshaping/include'     -fpic  -g -O2   -c init.cpp -o init.o
/nix/store/vh9fsdhgxcnab2qk7vdp2palkkn6j3cp-gcc-wrapper-13.3.0/bin/c++ -std=gnu++17 -I"/nix/store/24ddr6bw9wks1qy4n9yi4vq13mxzkj4l-R-4.4.1/lib/R/include" -DNDEBUG -I./agg/include -I/nix/store/hl14fvf6jpfv30j4p8hqgzqpmrmx2m7b-freetype-2.13.3-dev/include/freetype2 -I/nix/store/yx2b89zg25dcj6q1rsfpk3zwnb4bxy3a-libpng-apng-1.6.43-dev/include/libpng16 -I/nix/store/r6i6hz4x08i63gmp5r6mrl1sf4mvq516-libtiff-4.7.0-dev/include -I/nix/store/p9jzk1lx5srmk3ygm9ba0vwlr1x5l7j2-libjpeg-turbo-3.0.3-dev/include -I'/nix/store/220r2bffnwz8f8q5hjxjaj8iji9akqbc-r-systemfonts-1.1.0/library/systemfonts/include' -I'/nix/store/i1mbi20bhrh426g2v69i15c0i5fh73vk-r-textshaping-0.4.0/library/textshaping/include'     -fpic  -g -O2   -c jpeg_dev.cpp -o jpeg_dev.o
/nix/store/vh9fsdhgxcnab2qk7vdp2palkkn6j3cp-gcc-wrapper-13.3.0/bin/c++ -std=gnu++17 -I"/nix/store/24ddr6bw9wks1qy4n9yi4vq13mxzkj4l-R-4.4.1/lib/R/include" -DNDEBUG -I./agg/include -I/nix/store/hl14fvf6jpfv30j4p8hqgzqpmrmx2m7b-freetype-2.13.3-dev/include/freetype2 -I/nix/store/yx2b89zg25dcj6q1rsfpk3zwnb4bxy3a-libpng-apng-1.6.43-dev/include/libpng16 -I/nix/store/r6i6hz4x08i63gmp5r6mrl1sf4mvq516-libtiff-4.7.0-dev/include -I/nix/store/p9jzk1lx5srmk3ygm9ba0vwlr1x5l7j2-libjpeg-turbo-3.0.3-dev/include -I'/nix/store/220r2bffnwz8f8q5hjxjaj8iji9akqbc-r-systemfonts-1.1.0/library/systemfonts/include' -I'/nix/store/i1mbi20bhrh426g2v69i15c0i5fh73vk-r-textshaping-0.4.0/library/textshaping/include'     -fpic  -g -O2   -c png_dev.cpp -o png_dev.o
/nix/store/vh9fsdhgxcnab2qk7vdp2palkkn6j3cp-gcc-wrapper-13.3.0/bin/c++ -std=gnu++17 -I"/nix/store/24ddr6bw9wks1qy4n9yi4vq13mxzkj4l-R-4.4.1/lib/R/include" -DNDEBUG -I./agg/include -I/nix/store/hl14fvf6jpfv30j4p8hqgzqpmrmx2m7b-freetype-2.13.3-dev/include/freetype2 -I/nix/store/yx2b89zg25dcj6q1rsfpk3zwnb4bxy3a-libpng-apng-1.6.43-dev/include/libpng16 -I/nix/store/r6i6hz4x08i63gmp5r6mrl1sf4mvq516-libtiff-4.7.0-dev/include -I/nix/store/p9jzk1lx5srmk3ygm9ba0vwlr1x5l7j2-libjpeg-turbo-3.0.3-dev/include -I'/nix/store/220r2bffnwz8f8q5hjxjaj8iji9akqbc-r-systemfonts-1.1.0/library/systemfonts/include' -I'/nix/store/i1mbi20bhrh426g2v69i15c0i5fh73vk-r-textshaping-0.4.0/library/textshaping/include'     -fpic  -g -O2   -c ppm_dev.cpp -o ppm_dev.o
/nix/store/vh9fsdhgxcnab2qk7vdp2palkkn6j3cp-gcc-wrapper-13.3.0/bin/c++ -std=gnu++17 -I"/nix/store/24ddr6bw9wks1qy4n9yi4vq13mxzkj4l-R-4.4.1/lib/R/include" -DNDEBUG -I./agg/include -I/nix/store/hl14fvf6jpfv30j4p8hqgzqpmrmx2m7b-freetype-2.13.3-dev/include/freetype2 -I/nix/store/yx2b89zg25dcj6q1rsfpk3zwnb4bxy3a-libpng-apng-1.6.43-dev/include/libpng16 -I/nix/store/r6i6hz4x08i63gmp5r6mrl1sf4mvq516-libtiff-4.7.0-dev/include -I/nix/store/p9jzk1lx5srmk3ygm9ba0vwlr1x5l7j2-libjpeg-turbo-3.0.3-dev/include -I'/nix/store/220r2bffnwz8f8q5hjxjaj8iji9akqbc-r-systemfonts-1.1.0/library/systemfonts/include' -I'/nix/store/i1mbi20bhrh426g2v69i15c0i5fh73vk-r-textshaping-0.4.0/library/textshaping/include'     -fpic  -g -O2   -c tiff_dev.cpp -o tiff_dev.o
/nix/store/vh9fsdhgxcnab2qk7vdp2palkkn6j3cp-gcc-wrapper-13.3.0/bin/c++ -std=gnu++17 -I"/nix/store/24ddr6bw9wks1qy4n9yi4vq13mxzkj4l-R-4.4.1/lib/R/include" -DNDEBUG -I./agg/include -I/nix/store/hl14fvf6jpfv30j4p8hqgzqpmrmx2m7b-freetype-2.13.3-dev/include/freetype2 -I/nix/store/yx2b89zg25dcj6q1rsfpk3zwnb4bxy3a-libpng-apng-1.6.43-dev/include/libpng16 -I/nix/store/r6i6hz4x08i63gmp5r6mrl1sf4mvq516-libtiff-4.7.0-dev/include -I/nix/store/p9jzk1lx5srmk3ygm9ba0vwlr1x5l7j2-libjpeg-turbo-3.0.3-dev/include -I'/nix/store/220r2bffnwz8f8q5hjxjaj8iji9akqbc-r-systemfonts-1.1.0/library/systemfonts/include' -I'/nix/store/i1mbi20bhrh426g2v69i15c0i5fh73vk-r-textshaping-0.4.0/library/textshaping/include'     -fpic  -g -O2   -c agg/src/agg_curves.cpp -o agg/src/agg_curves.o
/nix/store/vh9fsdhgxcnab2qk7vdp2palkkn6j3cp-gcc-wrapper-13.3.0/bin/c++ -std=gnu++17 -I"/nix/store/24ddr6bw9wks1qy4n9yi4vq13mxzkj4l-R-4.4.1/lib/R/include" -DNDEBUG -I./agg/include -I/nix/store/hl14fvf6jpfv30j4p8hqgzqpmrmx2m7b-freetype-2.13.3-dev/include/freetype2 -I/nix/store/yx2b89zg25dcj6q1rsfpk3zwnb4bxy3a-libpng-apng-1.6.43-dev/include/libpng16 -I/nix/store/r6i6hz4x08i63gmp5r6mrl1sf4mvq516-libtiff-4.7.0-dev/include -I/nix/store/p9jzk1lx5srmk3ygm9ba0vwlr1x5l7j2-libjpeg-turbo-3.0.3-dev/include -I'/nix/store/220r2bffnwz8f8q5hjxjaj8iji9akqbc-r-systemfonts-1.1.0/library/systemfonts/include' -I'/nix/store/i1mbi20bhrh426g2v69i15c0i5fh73vk-r-textshaping-0.4.0/library/textshaping/include'     -fpic  -g -O2   -c agg/src/agg_font_freetype.cpp -o agg/src/agg_font_freetype.o
/nix/store/vh9fsdhgxcnab2qk7vdp2palkkn6j3cp-gcc-wrapper-13.3.0/bin/c++ -std=gnu++17 -I"/nix/store/24ddr6bw9wks1qy4n9yi4vq13mxzkj4l-R-4.4.1/lib/R/include" -DNDEBUG -I./agg/include -I/nix/store/hl14fvf6jpfv30j4p8hqgzqpmrmx2m7b-freetype-2.13.3-dev/include/freetype2 -I/nix/store/yx2b89zg25dcj6q1rsfpk3zwnb4bxy3a-libpng-apng-1.6.43-dev/include/libpng16 -I/nix/store/r6i6hz4x08i63gmp5r6mrl1sf4mvq516-libtiff-4.7.0-dev/include -I/nix/store/p9jzk1lx5srmk3ygm9ba0vwlr1x5l7j2-libjpeg-turbo-3.0.3-dev/include -I'/nix/store/220r2bffnwz8f8q5hjxjaj8iji9akqbc-r-systemfonts-1.1.0/library/systemfonts/include' -I'/nix/store/i1mbi20bhrh426g2v69i15c0i5fh73vk-r-textshaping-0.4.0/library/textshaping/include'     -fpic  -g -O2   -c agg/src/agg_image_filters.cpp -o agg/src/agg_image_filters.o
/nix/store/vh9fsdhgxcnab2qk7vdp2palkkn6j3cp-gcc-wrapper-13.3.0/bin/c++ -std=gnu++17 -I"/nix/store/24ddr6bw9wks1qy4n9yi4vq13mxzkj4l-R-4.4.1/lib/R/include" -DNDEBUG -I./agg/include -I/nix/store/hl14fvf6jpfv30j4p8hqgzqpmrmx2m7b-freetype-2.13.3-dev/include/freetype2 -I/nix/store/yx2b89zg25dcj6q1rsfpk3zwnb4bxy3a-libpng-apng-1.6.43-dev/include/libpng16 -I/nix/store/r6i6hz4x08i63gmp5r6mrl1sf4mvq516-libtiff-4.7.0-dev/include -I/nix/store/p9jzk1lx5srmk3ygm9ba0vwlr1x5l7j2-libjpeg-turbo-3.0.3-dev/include -I'/nix/store/220r2bffnwz8f8q5hjxjaj8iji9akqbc-r-systemfonts-1.1.0/library/systemfonts/include' -I'/nix/store/i1mbi20bhrh426g2v69i15c0i5fh73vk-r-textshaping-0.4.0/library/textshaping/include'     -fpic  -g -O2   -c agg/src/agg_trans_affine.cpp -o agg/src/agg_trans_affine.o
/nix/store/vh9fsdhgxcnab2qk7vdp2palkkn6j3cp-gcc-wrapper-13.3.0/bin/c++ -std=gnu++17 -I"/nix/store/24ddr6bw9wks1qy4n9yi4vq13mxzkj4l-R-4.4.1/lib/R/include" -DNDEBUG -I./agg/include -I/nix/store/hl14fvf6jpfv30j4p8hqgzqpmrmx2m7b-freetype-2.13.3-dev/include/freetype2 -I/nix/store/yx2b89zg25dcj6q1rsfpk3zwnb4bxy3a-libpng-apng-1.6.43-dev/include/libpng16 -I/nix/store/r6i6hz4x08i63gmp5r6mrl1sf4mvq516-libtiff-4.7.0-dev/include -I/nix/store/p9jzk1lx5srmk3ygm9ba0vwlr1x5l7j2-libjpeg-turbo-3.0.3-dev/include -I'/nix/store/220r2bffnwz8f8q5hjxjaj8iji9akqbc-r-systemfonts-1.1.0/library/systemfonts/include' -I'/nix/store/i1mbi20bhrh426g2v69i15c0i5fh73vk-r-textshaping-0.4.0/library/textshaping/include'     -fpic  -g -O2   -c agg/src/agg_vcgen_dash.cpp -o agg/src/agg_vcgen_dash.o
/nix/store/vh9fsdhgxcnab2qk7vdp2palkkn6j3cp-gcc-wrapper-13.3.0/bin/c++ -std=gnu++17 -I"/nix/store/24ddr6bw9wks1qy4n9yi4vq13mxzkj4l-R-4.4.1/lib/R/include" -DNDEBUG -I./agg/include -I/nix/store/hl14fvf6jpfv30j4p8hqgzqpmrmx2m7b-freetype-2.13.3-dev/include/freetype2 -I/nix/store/yx2b89zg25dcj6q1rsfpk3zwnb4bxy3a-libpng-apng-1.6.43-dev/include/libpng16 -I/nix/store/r6i6hz4x08i63gmp5r6mrl1sf4mvq516-libtiff-4.7.0-dev/include -I/nix/store/p9jzk1lx5srmk3ygm9ba0vwlr1x5l7j2-libjpeg-turbo-3.0.3-dev/include -I'/nix/store/220r2bffnwz8f8q5hjxjaj8iji9akqbc-r-systemfonts-1.1.0/library/systemfonts/include' -I'/nix/store/i1mbi20bhrh426g2v69i15c0i5fh73vk-r-textshaping-0.4.0/library/textshaping/include'     -fpic  -g -O2   -c agg/src/agg_vcgen_stroke.cpp -o agg/src/agg_vcgen_stroke.o
agg/src/agg_font_freetype.cpp: In instantiation of '[01m[Kbool agg::[01;32m[Kdecompose_ft_outline[m[K(const FT_Outline&, bool, const trans_affine&, PathStorage&) [35m[K[with PathStorage = path_storage_integer<int, 6>; FT_Outline = FT_Outline_][m[K[m[K':
[01m[Kagg/src/agg_font_freetype.cpp:1071:48:[m[K   required from here
[01m[Kagg/src/agg_font_freetype.cpp:182:35:[m[K [01;31m[Kerror: [m[Kinvalid conversion from '[01m[Kunsigned char*[m[K' to '[01m[Kchar*[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-fpermissive-fpermissive]8;;[m[K]
  182 |             tags  = [01;31m[Koutline.tags  + first[m[K;
      |                     [01;31m[K~~~~~~~~~~~~~~^~~~~~~[m[K
      |                                   [01;31m[K|[m[K
      |                                   [01;31m[Kunsigned char*[m[K
agg/src/agg_font_freetype.cpp: In instantiation of '[01m[Kbool agg::[01;32m[Kdecompose_ft_outline[m[K(const FT_Outline&, bool, const trans_affine&, PathStorage&) [35m[K[with PathStorage = path_storage_integer<short int, 6>; FT_Outline = FT_Outline_][m[K[m[K':
[01m[Kagg/src/agg_font_freetype.cpp:1092:48:[m[K   required from here
[01m[Kagg/src/agg_font_freetype.cpp:182:35:[m[K [01;31m[Kerror: [m[Kinvalid conversion from '[01m[Kunsigned char*[m[K' to '[01m[Kchar*[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-fpermissive-fpermissive]8;;[m[K]
  182 |             tags  = [01;31m[Koutline.tags  + first[m[K;
      |                     [01;31m[K~~~~~~~~~~~~~~^~~~~~~[m[K
      |                                   [01;31m[K|[m[K
      |                                   [01;31m[Kunsigned char*[m[K
make: *** [/nix/store/24ddr6bw9wks1qy4n9yi4vq13mxzkj4l-R-4.4.1/lib/R/etc/Makeconf:204: agg/src/agg_font_freetype.o] Error 1
make: *** Waiting for unfinished jobs....
ERROR: compilation failed for package 'ragg'
* removing '/nix/store/6hg3danr828wgkwzq0ppfz0c5mnr4zkv-r-ragg-1.3.2/library/ragg'
```
### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/mln6wr5z539qgldmsm4j1k8k0dm19yvz-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.11 (Vicuna), 24.11.20241010.b69de56`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0-dev-pre20241015-f607731
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yaro/.config/nix/nix.conf:/nix/store/8s35knds1b7rj9q3dv7zj1cv9axvx88r-plasma-workspace-6.1.5/etc/xdg/nix/nix.conf:/nix/store/rfr8ffp1nkli4nlhy2a8pxcqn02gbly8-kglobalacceld-6.1.5/etc/xdg/nix/nix.conf:/nix/store/w33p3hrwxdj129sjbzbbqlc7x9f75xsh-baloo-6.6.0/etc/xdg/nix/nix.conf:/home/yaro/.config/kdedefaults/nix/nix.conf:/nix/store/8s35knds1b7rj9q3dv7zj1cv9axvx88r-plasma-workspace-6.1.5/etc/xdg/nix/nix.conf:/nix/store/rfr8ffp1nkli4nlhy2a8pxcqn02gbly8-kglobalacceld-6.1.5/etc/xdg/nix/nix.conf:/nix/store/w33p3hrwxdj129sjbzbbqlc7x9f75xsh-baloo-6.6.0/etc/xdg/nix/nix.conf:/nix/store/8s35knds1b7rj9q3dv7zj1cv9axvx88r-plasma-workspace-6.1.5/etc/xdg/nix/nix.conf:/nix/store/rfr8ffp1nkli4nlhy2a8pxcqn02gbly8-kglobalacceld-6.1.5/etc/xdg/nix/nix.conf:/nix/store/w33p3hrwxdj129sjbzbbqlc7x9f75xsh-baloo-6.6.0/etc/xdg/nix/nix.conf:/home/yaro/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yaro/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yaro/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yaro/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ab5k9lbpqalbds2zq44avx6dzswrcxh2-lix-2.92.0-dev-pre20241015-f607731/share`
 - nixpkgs: `/nix/store/mln6wr5z539qgldmsm4j1k8k0dm19yvz-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349313
