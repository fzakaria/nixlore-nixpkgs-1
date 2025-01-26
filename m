From: "ionutnechita" <ionutnechita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mongodb-ce-8.0.4: Did not find version 8.0.4 in the output of the command
Date: Sun, 26 Jan 2025 15:45:53 +0000
Message-ID: <377016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377016
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The update could not be completed.

```
these 5 derivations will be built:
  /nix/store/417mdpk1wa9a45vzip87xpvxljqmfl7q-mongodb-ce-8.0.4.drv
  /nix/store/d9sg77vx7576p5rmkp8kvi556qk54aln-unit-mongodb.service.drv
  /nix/store/y42y3p81dyph6h0rvkr2vialc3q44znv-system-units.drv
  /nix/store/llb97srdhjq5y762jpx7xzbg8cmxh2zf-etc.drv
  /nix/store/12pl7wqlwdc4x86ci1bmnbn9mxs98dav-nixos-system-ionutnechita-arz2022-25.05beta743381.825479c345a7.drv
building '/nix/store/417mdpk1wa9a45vzip87xpvxljqmfl7q-mongodb-ce-8.0.4.drv'...
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/pr47z3zygqj2bx8mniv9zn1b8f2cy3s6-mongodb-linux-x86_64-ubuntu2204-8.0.4.tgz
source root is mongodb-linux-x86_64-ubuntu2204-8.0.4
setting SOURCE_DATE_EPOCH to timestamp 1732747777 of file "mongodb-linux-x86_64-ubuntu2204-8.0.4/bin/mongod"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4
shrinking /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4/bin/mongod
shrinking /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4/bin/mongos
checking for references to /build/ in /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4...
patching script interpreter paths in /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4
automatically fixing dependencies for ELF files
{'add_existing': True,
 'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [PosixPath('/nix/store/2pncza058j23x58njyi9wp1fxma4gllx-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/g1ny8whpdqjjkfpxgmdax2gyq1ybir26-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/ymildcka4gwnhs34lkxbjdrpdx98dwns-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/0vzg2sym332dcr3q2svf78fs7aqj8kfs-version-check-hook/lib'),
          PosixPath('/nix/store/bl9vwzyawyad6ldhvnnp28drzjm7q0v9-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/b4mv6ph8hj4y9qx5xf7zhqyb2fzpqhci-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/q84p4jvn5yalz937azdrfbyy32kl5s16-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/xxwkjlfikd5q8nnpyysnx4dla8r54w56-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/azfhp07yysbxvdhm78n43cjiwh1lb111-curl-8.11.1-dev/lib'),
          PosixPath('/nix/store/6qshp6mlih60gwrp4qrh03czi11xa5f9-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/mzhn6vgk5g9p63gvzj7pgyia2mfp2glw-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/nf35c6arwgbny5qv956yb369gp3g7xjl-brotli-1.1.0/lib'),
          PosixPath('/nix/store/sfgvdggh5gid6yvykdvf9i68cq69c58i-krb5-1.21.3-dev/lib'),
          PosixPath('/nix/store/a8in9g985fif85v4nhfgr4v1jcjmj34a-krb5-1.21.3-lib/lib'),
          PosixPath('/nix/store/4wli48kb9cr01gkl8y27zlfsq1l2hsri-krb5-1.21.3/lib'),
          PosixPath('/nix/store/i24yrs460f22czca891p7pdgqzfmfrxa-nghttp2-1.64.0-dev/lib'),
          PosixPath('/nix/store/0rj6253rsjf870lq2d9vba0ixhhqxkls-nghttp2-1.64.0-lib/lib'),
          PosixPath('/nix/store/6i9zd7blbs1l1xb2s2si57bjm0v1ckkf-nghttp2-1.64.0/lib'),
          PosixPath('/nix/store/dhlcng5baj1s26k8i6gb6kpyxgjmll71-libidn2-2.3.7-dev/lib'),
          PosixPath('/nix/store/2af6hcps0yqd0nd6mp1idmfpkjgzi332-libidn2-2.3.7-bin/lib'),
          PosixPath('/nix/store/ii1fdbyzymw9vj2ywxrmz34wbnlg4fb6-libidn2-2.3.7/lib'),
          PosixPath('/nix/store/liqflvxvksmwmccjilmky0gwxmdk58x3-openssl-3.3.2-dev/lib'),
          PosixPath('/nix/store/ppf3qysxs0689bjl8vjmmln4w456nvbm-openssl-3.3.2-bin/lib'),
          PosixPath('/nix/store/5926bc2bqkr0882p4m6yq3wy5brnbwlv-openssl-3.3.2/lib'),
          PosixPath('/nix/store/x0qa3k1jvl831lg3pw1bi6n7qg0k4m4d-libpsl-0.21.5-dev/lib'),
          PosixPath('/nix/store/z9s7bqws816dz0q2wr871s9b1drix7nl-publicsuffix-list-0-unstable-2024-12-24/lib'),
          PosixPath('/nix/store/znp95vnrxwq8m0fciaqs6fxcbm1pnfp8-libpsl-0.21.5-bin/lib'),
          PosixPath('/nix/store/7vpn5jvrwkj8jkc9gw9g36x6i14d32bv-libpsl-0.21.5/lib'),
          PosixPath('/nix/store/fm75w5nxscl602g6kwpcs5bg0qnjk841-libssh2-1.11.1-dev/lib'),
          PosixPath('/nix/store/4gayzkm893a42w0zy1jjnqzvcm3qm50j-libssh2-1.11.1/lib'),
          PosixPath('/nix/store/qr0p57jasfpkcacypjsyi62f69vyad3q-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/zv9shv0566mrq0lvrws448rs52gc56k1-zlib-1.3.1/lib'),
          PosixPath('/nix/store/z8rm18lw5qypq0124q72fp91djbnqxc9-zstd-1.5.6-dev/lib'),
          PosixPath('/nix/store/sh9j0jqldx78pdi8cw672fm79lbdhs6g-zstd-1.5.6-bin/lib'),
          PosixPath('/nix/store/c3q2k5kb7pmn5xvifjkschj4slyc55rp-zstd-1.5.6/lib'),
          PosixPath('/nix/store/wzlmn9jq15pbw61nmqcy5nnwv6dhpq09-curl-8.11.1-bin/lib'),
          PosixPath('/nix/store/gj70mjxd5zy310wq81znzr73rx6badsl-curl-8.11.1/lib'),
          PosixPath('/nix/store/9bzm5g670567swmg6vd1l7l4q5spvc80-gcc-14-20241116-lib/lib'),
          PosixPath('/nix/store/2pncza058j23x58njyi9wp1fxma4gllx-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/g1ny8whpdqjjkfpxgmdax2gyq1ybir26-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/ymildcka4gwnhs34lkxbjdrpdx98dwns-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/0vzg2sym332dcr3q2svf78fs7aqj8kfs-version-check-hook/lib'),
          PosixPath('/nix/store/bl9vwzyawyad6ldhvnnp28drzjm7q0v9-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/b4mv6ph8hj4y9qx5xf7zhqyb2fzpqhci-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/q84p4jvn5yalz937azdrfbyy32kl5s16-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/xxwkjlfikd5q8nnpyysnx4dla8r54w56-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/azfhp07yysbxvdhm78n43cjiwh1lb111-curl-8.11.1-dev/lib'),
          PosixPath('/nix/store/6qshp6mlih60gwrp4qrh03czi11xa5f9-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/mzhn6vgk5g9p63gvzj7pgyia2mfp2glw-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/nf35c6arwgbny5qv956yb369gp3g7xjl-brotli-1.1.0/lib'),
          PosixPath('/nix/store/sfgvdggh5gid6yvykdvf9i68cq69c58i-krb5-1.21.3-dev/lib'),
          PosixPath('/nix/store/a8in9g985fif85v4nhfgr4v1jcjmj34a-krb5-1.21.3-lib/lib'),
          PosixPath('/nix/store/4wli48kb9cr01gkl8y27zlfsq1l2hsri-krb5-1.21.3/lib'),
          PosixPath('/nix/store/i24yrs460f22czca891p7pdgqzfmfrxa-nghttp2-1.64.0-dev/lib'),
          PosixPath('/nix/store/0rj6253rsjf870lq2d9vba0ixhhqxkls-nghttp2-1.64.0-lib/lib'),
          PosixPath('/nix/store/6i9zd7blbs1l1xb2s2si57bjm0v1ckkf-nghttp2-1.64.0/lib'),
          PosixPath('/nix/store/dhlcng5baj1s26k8i6gb6kpyxgjmll71-libidn2-2.3.7-dev/lib'),
          PosixPath('/nix/store/2af6hcps0yqd0nd6mp1idmfpkjgzi332-libidn2-2.3.7-bin/lib'),
          PosixPath('/nix/store/ii1fdbyzymw9vj2ywxrmz34wbnlg4fb6-libidn2-2.3.7/lib'),
          PosixPath('/nix/store/liqflvxvksmwmccjilmky0gwxmdk58x3-openssl-3.3.2-dev/lib'),
          PosixPath('/nix/store/ppf3qysxs0689bjl8vjmmln4w456nvbm-openssl-3.3.2-bin/lib'),
          PosixPath('/nix/store/5926bc2bqkr0882p4m6yq3wy5brnbwlv-openssl-3.3.2/lib'),
          PosixPath('/nix/store/x0qa3k1jvl831lg3pw1bi6n7qg0k4m4d-libpsl-0.21.5-dev/lib'),
          PosixPath('/nix/store/z9s7bqws816dz0q2wr871s9b1drix7nl-publicsuffix-list-0-unstable-2024-12-24/lib'),
          PosixPath('/nix/store/znp95vnrxwq8m0fciaqs6fxcbm1pnfp8-libpsl-0.21.5-bin/lib'),
          PosixPath('/nix/store/7vpn5jvrwkj8jkc9gw9g36x6i14d32bv-libpsl-0.21.5/lib'),
          PosixPath('/nix/store/fm75w5nxscl602g6kwpcs5bg0qnjk841-libssh2-1.11.1-dev/lib'),
          PosixPath('/nix/store/4gayzkm893a42w0zy1jjnqzvcm3qm50j-libssh2-1.11.1/lib'),
          PosixPath('/nix/store/qr0p57jasfpkcacypjsyi62f69vyad3q-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/zv9shv0566mrq0lvrws448rs52gc56k1-zlib-1.3.1/lib'),
          PosixPath('/nix/store/z8rm18lw5qypq0124q72fp91djbnqxc9-zstd-1.5.6-dev/lib'),
          PosixPath('/nix/store/sh9j0jqldx78pdi8cw672fm79lbdhs6g-zstd-1.5.6-bin/lib'),
          PosixPath('/nix/store/c3q2k5kb7pmn5xvifjkschj4slyc55rp-zstd-1.5.6/lib'),
          PosixPath('/nix/store/wzlmn9jq15pbw61nmqcy5nnwv6dhpq09-curl-8.11.1-bin/lib'),
          PosixPath('/nix/store/gj70mjxd5zy310wq81znzr73rx6badsl-curl-8.11.1/lib'),
          PosixPath('/nix/store/9bzm5g670567swmg6vd1l7l4q5spvc80-gcc-14-20241116-lib/lib')],
 'paths': [PosixPath('/nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4')],
 'recursive': True,
 'runtime_dependencies': []}
setting interpreter of /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4/bin/mongod
searching for dependencies of /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4/bin/mongod
    libcurl.so.4 -> found: /nix/store/gj70mjxd5zy310wq81znzr73rx6badsl-curl-8.11.1/lib
    libcrypto.so.3 -> found: /nix/store/5926bc2bqkr0882p4m6yq3wy5brnbwlv-openssl-3.3.2/lib
    libssl.so.3 -> found: /nix/store/5926bc2bqkr0882p4m6yq3wy5brnbwlv-openssl-3.3.2/lib
    libgcc_s.so.1 -> found: /nix/store/nmwhzmw3jxk5xx09jji890hqpx5vyvd4-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/gj70mjxd5zy310wq81znzr73rx6badsl-curl-8.11.1/lib:/nix/store/5926bc2bqkr0882p4m6yq3wy5brnbwlv-openssl-3.3.2/lib:/nix/store/nmwhzmw3jxk5xx09jji890hqpx5vyvd4-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4/bin/mongos
searching for dependencies of /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4/bin/mongos
    libcurl.so.4 -> found: /nix/store/gj70mjxd5zy310wq81znzr73rx6badsl-curl-8.11.1/lib
    libcrypto.so.3 -> found: /nix/store/5926bc2bqkr0882p4m6yq3wy5brnbwlv-openssl-3.3.2/lib
    libssl.so.3 -> found: /nix/store/5926bc2bqkr0882p4m6yq3wy5brnbwlv-openssl-3.3.2/lib
    libgcc_s.so.1 -> found: /nix/store/nmwhzmw3jxk5xx09jji890hqpx5vyvd4-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/gj70mjxd5zy310wq81znzr73rx6badsl-curl-8.11.1/lib:/nix/store/5926bc2bqkr0882p4m6yq3wy5brnbwlv-openssl-3.3.2/lib:/nix/store/nmwhzmw3jxk5xx09jji890hqpx5vyvd4-gcc-14-20241116-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 8.0.4 in the output of the command /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4/bin/mongod --version
93 src/third_party/tcmalloc/dist/tcmalloc/internal/sysinfo.cc:123] CHECK in NumPossibleCPUsNoCache: cpus.has_value() (false) 
error: builder for '/nix/store/417mdpk1wa9a45vzip87xpvxljqmfl7q-mongodb-ce-8.0.4.drv' failed with exit code 2

```

### Steps to reproduce

```
nixos-rebuild switch --upgrade
```

```
  services.mongodb.enable = true;
  services.mongodb.package = pkgs.mongodb-ce;
```

### Expected behaviour

mongodb is installed correctly in NixOS

### Screenshots

_No response_

### Relevant log output

```console
nixos-rebuild switch --upgrade
unpacking 2 channels...
building Nix...
building the system configuration...
these 5 derivations will be built:
  /nix/store/417mdpk1wa9a45vzip87xpvxljqmfl7q-mongodb-ce-8.0.4.drv
  /nix/store/d9sg77vx7576p5rmkp8kvi556qk54aln-unit-mongodb.service.drv
  /nix/store/y42y3p81dyph6h0rvkr2vialc3q44znv-system-units.drv
  /nix/store/llb97srdhjq5y762jpx7xzbg8cmxh2zf-etc.drv
  /nix/store/12pl7wqlwdc4x86ci1bmnbn9mxs98dav-nixos-system-ionutnechita-arz2022-25.05beta743381.825479c345a7.drv
building '/nix/store/417mdpk1wa9a45vzip87xpvxljqmfl7q-mongodb-ce-8.0.4.drv'...
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/pr47z3zygqj2bx8mniv9zn1b8f2cy3s6-mongodb-linux-x86_64-ubuntu2204-8.0.4.tgz
source root is mongodb-linux-x86_64-ubuntu2204-8.0.4
setting SOURCE_DATE_EPOCH to timestamp 1732747777 of file "mongodb-linux-x86_64-ubuntu2204-8.0.4/bin/mongod"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4
shrinking /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4/bin/mongod
shrinking /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4/bin/mongos
checking for references to /build/ in /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4...
patching script interpreter paths in /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4
automatically fixing dependencies for ELF files
{'add_existing': True,
 'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [PosixPath('/nix/store/2pncza058j23x58njyi9wp1fxma4gllx-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/g1ny8whpdqjjkfpxgmdax2gyq1ybir26-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/ymildcka4gwnhs34lkxbjdrpdx98dwns-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/0vzg2sym332dcr3q2svf78fs7aqj8kfs-version-check-hook/lib'),
          PosixPath('/nix/store/bl9vwzyawyad6ldhvnnp28drzjm7q0v9-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/b4mv6ph8hj4y9qx5xf7zhqyb2fzpqhci-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/q84p4jvn5yalz937azdrfbyy32kl5s16-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/xxwkjlfikd5q8nnpyysnx4dla8r54w56-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/azfhp07yysbxvdhm78n43cjiwh1lb111-curl-8.11.1-dev/lib'),
          PosixPath('/nix/store/6qshp6mlih60gwrp4qrh03czi11xa5f9-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/mzhn6vgk5g9p63gvzj7pgyia2mfp2glw-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/nf35c6arwgbny5qv956yb369gp3g7xjl-brotli-1.1.0/lib'),
          PosixPath('/nix/store/sfgvdggh5gid6yvykdvf9i68cq69c58i-krb5-1.21.3-dev/lib'),
          PosixPath('/nix/store/a8in9g985fif85v4nhfgr4v1jcjmj34a-krb5-1.21.3-lib/lib'),
          PosixPath('/nix/store/4wli48kb9cr01gkl8y27zlfsq1l2hsri-krb5-1.21.3/lib'),
          PosixPath('/nix/store/i24yrs460f22czca891p7pdgqzfmfrxa-nghttp2-1.64.0-dev/lib'),
          PosixPath('/nix/store/0rj6253rsjf870lq2d9vba0ixhhqxkls-nghttp2-1.64.0-lib/lib'),
          PosixPath('/nix/store/6i9zd7blbs1l1xb2s2si57bjm0v1ckkf-nghttp2-1.64.0/lib'),
          PosixPath('/nix/store/dhlcng5baj1s26k8i6gb6kpyxgjmll71-libidn2-2.3.7-dev/lib'),
          PosixPath('/nix/store/2af6hcps0yqd0nd6mp1idmfpkjgzi332-libidn2-2.3.7-bin/lib'),
          PosixPath('/nix/store/ii1fdbyzymw9vj2ywxrmz34wbnlg4fb6-libidn2-2.3.7/lib'),
          PosixPath('/nix/store/liqflvxvksmwmccjilmky0gwxmdk58x3-openssl-3.3.2-dev/lib'),
          PosixPath('/nix/store/ppf3qysxs0689bjl8vjmmln4w456nvbm-openssl-3.3.2-bin/lib'),
          PosixPath('/nix/store/5926bc2bqkr0882p4m6yq3wy5brnbwlv-openssl-3.3.2/lib'),
          PosixPath('/nix/store/x0qa3k1jvl831lg3pw1bi6n7qg0k4m4d-libpsl-0.21.5-dev/lib'),
          PosixPath('/nix/store/z9s7bqws816dz0q2wr871s9b1drix7nl-publicsuffix-list-0-unstable-2024-12-24/lib'),
          PosixPath('/nix/store/znp95vnrxwq8m0fciaqs6fxcbm1pnfp8-libpsl-0.21.5-bin/lib'),
          PosixPath('/nix/store/7vpn5jvrwkj8jkc9gw9g36x6i14d32bv-libpsl-0.21.5/lib'),
          PosixPath('/nix/store/fm75w5nxscl602g6kwpcs5bg0qnjk841-libssh2-1.11.1-dev/lib'),
          PosixPath('/nix/store/4gayzkm893a42w0zy1jjnqzvcm3qm50j-libssh2-1.11.1/lib'),
          PosixPath('/nix/store/qr0p57jasfpkcacypjsyi62f69vyad3q-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/zv9shv0566mrq0lvrws448rs52gc56k1-zlib-1.3.1/lib'),
          PosixPath('/nix/store/z8rm18lw5qypq0124q72fp91djbnqxc9-zstd-1.5.6-dev/lib'),
          PosixPath('/nix/store/sh9j0jqldx78pdi8cw672fm79lbdhs6g-zstd-1.5.6-bin/lib'),
          PosixPath('/nix/store/c3q2k5kb7pmn5xvifjkschj4slyc55rp-zstd-1.5.6/lib'),
          PosixPath('/nix/store/wzlmn9jq15pbw61nmqcy5nnwv6dhpq09-curl-8.11.1-bin/lib'),
          PosixPath('/nix/store/gj70mjxd5zy310wq81znzr73rx6badsl-curl-8.11.1/lib'),
          PosixPath('/nix/store/9bzm5g670567swmg6vd1l7l4q5spvc80-gcc-14-20241116-lib/lib'),
          PosixPath('/nix/store/2pncza058j23x58njyi9wp1fxma4gllx-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/g1ny8whpdqjjkfpxgmdax2gyq1ybir26-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/ymildcka4gwnhs34lkxbjdrpdx98dwns-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/0vzg2sym332dcr3q2svf78fs7aqj8kfs-version-check-hook/lib'),
          PosixPath('/nix/store/bl9vwzyawyad6ldhvnnp28drzjm7q0v9-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/b4mv6ph8hj4y9qx5xf7zhqyb2fzpqhci-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/q84p4jvn5yalz937azdrfbyy32kl5s16-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/xxwkjlfikd5q8nnpyysnx4dla8r54w56-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/azfhp07yysbxvdhm78n43cjiwh1lb111-curl-8.11.1-dev/lib'),
          PosixPath('/nix/store/6qshp6mlih60gwrp4qrh03czi11xa5f9-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/mzhn6vgk5g9p63gvzj7pgyia2mfp2glw-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/nf35c6arwgbny5qv956yb369gp3g7xjl-brotli-1.1.0/lib'),
          PosixPath('/nix/store/sfgvdggh5gid6yvykdvf9i68cq69c58i-krb5-1.21.3-dev/lib'),
          PosixPath('/nix/store/a8in9g985fif85v4nhfgr4v1jcjmj34a-krb5-1.21.3-lib/lib'),
          PosixPath('/nix/store/4wli48kb9cr01gkl8y27zlfsq1l2hsri-krb5-1.21.3/lib'),
          PosixPath('/nix/store/i24yrs460f22czca891p7pdgqzfmfrxa-nghttp2-1.64.0-dev/lib'),
          PosixPath('/nix/store/0rj6253rsjf870lq2d9vba0ixhhqxkls-nghttp2-1.64.0-lib/lib'),
          PosixPath('/nix/store/6i9zd7blbs1l1xb2s2si57bjm0v1ckkf-nghttp2-1.64.0/lib'),
          PosixPath('/nix/store/dhlcng5baj1s26k8i6gb6kpyxgjmll71-libidn2-2.3.7-dev/lib'),
          PosixPath('/nix/store/2af6hcps0yqd0nd6mp1idmfpkjgzi332-libidn2-2.3.7-bin/lib'),
          PosixPath('/nix/store/ii1fdbyzymw9vj2ywxrmz34wbnlg4fb6-libidn2-2.3.7/lib'),
          PosixPath('/nix/store/liqflvxvksmwmccjilmky0gwxmdk58x3-openssl-3.3.2-dev/lib'),
          PosixPath('/nix/store/ppf3qysxs0689bjl8vjmmln4w456nvbm-openssl-3.3.2-bin/lib'),
          PosixPath('/nix/store/5926bc2bqkr0882p4m6yq3wy5brnbwlv-openssl-3.3.2/lib'),
          PosixPath('/nix/store/x0qa3k1jvl831lg3pw1bi6n7qg0k4m4d-libpsl-0.21.5-dev/lib'),
          PosixPath('/nix/store/z9s7bqws816dz0q2wr871s9b1drix7nl-publicsuffix-list-0-unstable-2024-12-24/lib'),
          PosixPath('/nix/store/znp95vnrxwq8m0fciaqs6fxcbm1pnfp8-libpsl-0.21.5-bin/lib'),
          PosixPath('/nix/store/7vpn5jvrwkj8jkc9gw9g36x6i14d32bv-libpsl-0.21.5/lib'),
          PosixPath('/nix/store/fm75w5nxscl602g6kwpcs5bg0qnjk841-libssh2-1.11.1-dev/lib'),
          PosixPath('/nix/store/4gayzkm893a42w0zy1jjnqzvcm3qm50j-libssh2-1.11.1/lib'),
          PosixPath('/nix/store/qr0p57jasfpkcacypjsyi62f69vyad3q-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/zv9shv0566mrq0lvrws448rs52gc56k1-zlib-1.3.1/lib'),
          PosixPath('/nix/store/z8rm18lw5qypq0124q72fp91djbnqxc9-zstd-1.5.6-dev/lib'),
          PosixPath('/nix/store/sh9j0jqldx78pdi8cw672fm79lbdhs6g-zstd-1.5.6-bin/lib'),
          PosixPath('/nix/store/c3q2k5kb7pmn5xvifjkschj4slyc55rp-zstd-1.5.6/lib'),
          PosixPath('/nix/store/wzlmn9jq15pbw61nmqcy5nnwv6dhpq09-curl-8.11.1-bin/lib'),
          PosixPath('/nix/store/gj70mjxd5zy310wq81znzr73rx6badsl-curl-8.11.1/lib'),
          PosixPath('/nix/store/9bzm5g670567swmg6vd1l7l4q5spvc80-gcc-14-20241116-lib/lib')],
 'paths': [PosixPath('/nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4')],
 'recursive': True,
 'runtime_dependencies': []}
setting interpreter of /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4/bin/mongod
searching for dependencies of /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4/bin/mongod
    libcurl.so.4 -> found: /nix/store/gj70mjxd5zy310wq81znzr73rx6badsl-curl-8.11.1/lib
    libcrypto.so.3 -> found: /nix/store/5926bc2bqkr0882p4m6yq3wy5brnbwlv-openssl-3.3.2/lib
    libssl.so.3 -> found: /nix/store/5926bc2bqkr0882p4m6yq3wy5brnbwlv-openssl-3.3.2/lib
    libgcc_s.so.1 -> found: /nix/store/nmwhzmw3jxk5xx09jji890hqpx5vyvd4-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/gj70mjxd5zy310wq81znzr73rx6badsl-curl-8.11.1/lib:/nix/store/5926bc2bqkr0882p4m6yq3wy5brnbwlv-openssl-3.3.2/lib:/nix/store/nmwhzmw3jxk5xx09jji890hqpx5vyvd4-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4/bin/mongos
searching for dependencies of /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4/bin/mongos
    libcurl.so.4 -> found: /nix/store/gj70mjxd5zy310wq81znzr73rx6badsl-curl-8.11.1/lib
    libcrypto.so.3 -> found: /nix/store/5926bc2bqkr0882p4m6yq3wy5brnbwlv-openssl-3.3.2/lib
    libssl.so.3 -> found: /nix/store/5926bc2bqkr0882p4m6yq3wy5brnbwlv-openssl-3.3.2/lib
    libgcc_s.so.1 -> found: /nix/store/nmwhzmw3jxk5xx09jji890hqpx5vyvd4-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/gj70mjxd5zy310wq81znzr73rx6badsl-curl-8.11.1/lib:/nix/store/5926bc2bqkr0882p4m6yq3wy5brnbwlv-openssl-3.3.2/lib:/nix/store/nmwhzmw3jxk5xx09jji890hqpx5vyvd4-gcc-14-20241116-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 8.0.4 in the output of the command /nix/store/g89qr4yf1508wgfazxb6h7xqjy9dhfkd-mongodb-ce-8.0.4/bin/mongod --version
93 src/third_party/tcmalloc/dist/tcmalloc/internal/sysinfo.cc:123] CHECK in NumPossibleCPUsNoCache: cpus.has_value() (false) 
error: builder for '/nix/store/417mdpk1wa9a45vzip87xpvxljqmfl7q-mongodb-ce-8.0.4.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/d9sg77vx7576p5rmkp8kvi556qk54aln-unit-mongodb.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y42y3p81dyph6h0rvkr2vialc3q44znv-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/llb97srdhjq5y762jpx7xzbg8cmxh2zf-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/12pl7wqlwdc4x86ci1bmnbn9mxs98dav-nixos-system-ionutnechita-arz2022-25.05beta743381.825479c345a7.drv' failed to build
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05beta742845.0aa475546ed2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377016
