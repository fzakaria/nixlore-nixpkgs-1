From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pcloud
Date: Fri, 07 Feb 2025 19:10:26 +0000
Message-ID: <380176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380176
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build pcloud

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1kki7jyl5lkqj0cdamdf0nw9f5rn8jlm-pcloud-1.14.9-extracted
source root is pcloud-1.14.9-extracted
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./resources/app/node_modules/ffi/deps/libffi/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./resources/app/node_modules/ffi/deps/libffi/config.guess
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
substituteStream() in derivation pcloud-1.14.9: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'app/pcloud.desktop')
Running phase: dropIconThemeCache
@nix { "action": "setPhase", "phase": "dropIconThemeCache" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/libffmpeg.so
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/libnode.so
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/pcloud
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/app/libs/libpcloudcc_lib.so
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/app/libs/libpcloudcc_lib_dbg.so
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/node_modules/ffi/build/Release/ffi_bindings.node
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/node_modules/ref/build/Release/binding.node
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib/libXss.so.1
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib/libXtst.so.6
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib/libappindicator.so.1
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib/libgconf-2.so.4
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib/libindicator.so.7
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib/libnotify.so.4
shrinking RPATHs of ELF executables and libraries in /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/libffmpeg.so
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/libnode.so
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/pcloud
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/app/libs/libpcloudcc_lib.so
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/app/libs/libpcloudcc_lib_dbg.so
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/node_modules/ffi/build/Release/ffi_bindings.node
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/node_modules/ref/build/Release/binding.node
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib/libXss.so.1
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib/libXtst.so.6
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib/libappindicator.so.1
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib/libgconf-2.so.4
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib/libindicator.so.7
shrinking /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib/libnotify.so.4
checking for references to /build/ in /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9...
patching script interpreter paths in /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9
/nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/node_modules/ffi/deps/libffi/compile: interpreter directive changed from "#! /bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/node_modules/ffi/deps/libffi/config.guess: interpreter directive changed from "#! /bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/node_modules/ffi/deps/libffi/config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/node_modules/ffi/deps/libffi/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/node_modules/ffi/deps/libffi/depcomp: interpreter directive changed from "#! /bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/node_modules/ffi/deps/libffi/install-sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/node_modules/ffi/deps/libffi/missing: interpreter directive changed from "#! /bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/node_modules/ffi/deps/libffi/msvcc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/node_modules/ffi/deps/libffi/src/arm/gentramp.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/node_modules/ref/docs/gh-pages.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/bin
automatically fixing dependencies for ELF files
{'add_existing': True,
 'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [PosixPath('/nix/store/q445rxwiic968k333mk23dg56nhvpfhf-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/1bcgrprfwvh8dyxxgnw5kjn7pcbpsfja-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/k0ccjvs1anhawhvrmjbpx7kzjvmzw24m-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/xg8v1qy2812g3zi6dpagqxkr7hscib8i-patchelf-0.18.0-unstable-2025-01-07/lib'),
          PosixPath('/nix/store/f04zhapn8n8w6yrd35s8sd9qmjp8g9ry-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/b9qv2l6dy15jy7pvarzjpn0yl33rdrbc-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/shr47253n0j4c4lpvv6fmlvaq7vfvc3x-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/q84p4jvn5yalz937azdrfbyy32kl5s16-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/4ijy8jbsiqmj37avrk83gn2m903486mr-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/vrkxj51s4a1awh7m4p4f1w29wad5s20m-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/r1jmr26x1xj47c1x800fdyvcpikq3vq9-alsa-lib-1.2.13-dev/lib'),
          PosixPath('/nix/store/crzf75f33p8jaids1brwsqg5psx01g5f-alsa-lib-1.2.13/lib'),
          PosixPath('/nix/store/2229f46f1zrna88bc0hrca5823zh0sjw-dbus-glib-0.112-dev/lib'),
          PosixPath('/nix/store/wpig5y0filazvimab9sq4jqr29n9472n-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/xgc7hmrxmjcqzxv9ck85csk5xx2nhbij-expat-2.6.4-dev/lib'),
          PosixPath('/nix/store/wh44r80xfs54l63xcg1fflvmgbvzbq8a-expat-2.6.4/lib'),
          PosixPath('/nix/store/gimhlpcv0qzrlxqnbwh67ab3x1nvdnxv-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/0mr2annxs94qbs8l0rcmkd5b4mbnbc2h-dbus-1.14.10/lib'),
          PosixPath('/nix/store/ck6zfmyhb81wjq86zy6jxdisf3i89a5x-glib-2.82.4-dev/lib'),
          PosixPath('/nix/store/wvz2wwp4pkm550i9a33yqwmzj4mkqbk4-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/jb442jir0a2x7zsk0d63xb6rh8p280ai-zlib-1.3.1/lib'),
          PosixPath('/nix/store/1nj8bdrc9ws3377gyj5jq3ab9czi94pc-libffi-3.4.6-dev/lib'),
          PosixPath('/nix/store/38q0ckkjzqfghf7ri1906zsl2pbi0bnj-libffi-3.4.6/lib'),
          PosixPath('/nix/store/r48y0ydp5f92if0ribjln4hcg2jkqif5-gettext-0.22.5/lib'),
          PosixPath('/nix/store/ir5078058nmc9rx6w0r4mk7jkzqxjqsz-glibc-iconv-2.40/lib'),
          PosixPath('/nix/store/dhk9rjvrblcbsv68mw32jjlaw9v08j1d-glib-2.82.4-bin/lib'),
          PosixPath('/nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib'),
          PosixPath('/nix/store/jmn9gsc1qj78zyj1p90q7dr0y4f1fi1y-dbus-glib-0.112/lib'),
          PosixPath('/nix/store/98m3c3nw87whaxs843irn5hkb2g6md1y-fuse-2.9.9-dev/lib'),
          PosixPath('/nix/store/arvxw5gj7nvls1r06pxk3z7ihfa0zyf0-fuse-2.9.9/lib'),
          PosixPath('/nix/store/mcs2dnknkcsjbf0kxhfzxr3g46nxqxj2-gtk+3-3.24.43-dev/lib'),
          PosixPath('/nix/store/j9rppcgghyfdfd4hhl3sdrfqk4f8zlyv-at-spi2-core-2.54.1-dev/lib'),
          PosixPath('/nix/store/7mqr7v28fgxwfqbdcw91qq9qlqvl63hx-at-spi2-core-2.54.1/lib'),
          PosixPath('/nix/store/xv9z99xzwl8jsm5469z31pk48d1ia0vv-cairo-1.18.2-dev/lib'),
          PosixPath('/nix/store/vrcj3d2c11sd5cw4d5r17ymbpixqfrf1-fontconfig-2.15.0-dev/lib'),
          PosixPath('/nix/store/9f70v16k4l89g7hfwkyl0gz8hg7ac1qb-freetype-2.13.3-dev/lib'),
          PosixPath('/nix/store/lydcsb0s57gsxyk7s6h8p4sj3s0y47r3-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/hpppxlcfvjzrvvcvhcm47divp65gbwq1-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/vv1w45nb0rfqc6n76s11ip085kg1js86-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/vj4yg07caqph51fihavhin0pak6wj412-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/6h75nd43hbzp7pcan8w5bmqrq33lvhs2-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/hpspriz4p7xa5d8rvb7csz4cm49nsay4-brotli-1.1.0/lib'),
          PosixPath('/nix/store/m7d4d995ihyib6jn59746dyl3kjjdy00-libpng-apng-1.6.43-dev/lib'),
          PosixPath('/nix/store/s4lrk22m2jp6symmx9kk7pcvbim1awq4-libpng-apng-1.6.43/lib'),
          PosixPath('/nix/store/4wv9v4iqai3hmycw9y5iv49bgfcdc6ya-freetype-2.13.3/lib'),
          PosixPath('/nix/store/2ynwbywyaxk4wgl8d3xrb9dzkdzv241x-fontconfig-2.15.0-bin/lib'),
          PosixPath('/nix/store/s6bb63s6k68pzvmr1i43z3yd67jbnizk-fontconfig-2.15.0-lib/lib'),
          PosixPath('/nix/store/s2c7885imhhnfxpkcl1qmprqkv7x8cib-pixman-0.44.2/lib'),
          PosixPath('/nix/store/hhvkyc7wylaxgrrrcxkyn054l82g8ly6-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/64ia61iphq1ciqlvgra9d9rzfgycfy5k-xorgproto-2024.1/lib'),
          PosixPath('/nix/store/4rbsyymddgka5zvc54k8nca1bnjcn9z7-libXau-1.0.12-dev/lib'),
          PosixPath('/nix/store/pjn9a9zvdcdjx08ahvxl0a116d2d6q32-libXau-1.0.12/lib'),
          PosixPath('/nix/store/n3d6zzfmfy6s36s9hadwrp56gvxpiy8g-libXext-1.3.6/lib'),
          PosixPath('/nix/store/gi3ad4r98jk6yfkizddvd6m2mh1r88z1-libXrender-0.9.12-dev/lib'),
          PosixPath('/nix/store/0avg03163r3lfb56rcdwb0fv0dc3zbaj-libX11-1.8.10-dev/lib'),
          PosixPath('/nix/store/lbhmjp3b61g5gy4vy1gb34qsgrgw720d-libxcb-1.17.0-dev/lib'),
          PosixPath('/nix/store/9r75y0673s5h26q5ibhavvw0mxpzpz39-libxcb-1.17.0/lib'),
          PosixPath('/nix/store/80r6vnyb23f84b4jx3qdb9spy3f02akk-libX11-1.8.10/lib'),
          PosixPath('/nix/store/j9j0pkp5yj5r795v6yk3vw1mz4zyc42j-libXrender-0.9.12/lib'),
          PosixPath('/nix/store/an1hxw23bnhfra8a4wn9yf908z1gdj7b-cairo-1.18.2/lib'),
          PosixPath('/nix/store/8ki1yk73jrfkffprgv81fprvwb389akm-fribidi-1.0.16-dev/lib'),
          PosixPath('/nix/store/lyvcdkcha9k328nmc8lwfnj1x59sxpki-fribidi-1.0.16/lib'),
          PosixPath('/nix/store/w9hjl2hk09xdrvjr98b1gvk790d8820d-gdk-pixbuf-2.42.12-dev/lib'),
          PosixPath('/nix/store/8f3g0crdy6a89jm7w6lyrfi7ic93rgw9-libtiff-4.7.0-dev/lib'),
          PosixPath('/nix/store/cz61q4fa4wz6pdqyda97yjlh72729mb9-libdeflate-1.23/lib'),
          PosixPath('/nix/store/r6l7p1j1fl4syzcxi7qchph2s7n0bgx6-libjpeg-turbo-3.0.4-dev/lib'),
          PosixPath('/nix/store/94wc540k8sdwvzbd18cqgp3v26rsqzad-libjpeg-turbo-3.0.4-bin/lib'),
          PosixPath('/nix/store/r8wi7x5qmr3ld2jj4bqk11gwf585z10a-libjpeg-turbo-3.0.4/lib'),
          PosixPath('/nix/store/5cvdw61bmh4vzxssqs2s2whsrrm5kpsa-libwebp-1.5.0/lib'),
          PosixPath('/nix/store/66xyqiqgl95hvdwc0mhzynwkplvzkbjw-xz-5.6.3-dev/lib'),
          PosixPath('/nix/store/rrv4bd5i7rp2m7j8ix4kl8bzijhh8gd3-xz-5.6.3-bin/lib'),
          PosixPath('/nix/store/s9qwscklmg3a6r5mda34f8iyrv8dmail-xz-5.6.3/lib'),
          PosixPath('/nix/store/dlwar8yval6cqyln15p6i3flg268v22a-zstd-1.5.6-dev/lib'),
          PosixPath('/nix/store/41ahrjgcrncfknqj1kzzhyqg2s7sagcm-zstd-1.5.6-bin/lib'),
          PosixPath('/nix/store/b2sdg3i6z4llcfmz1wm246hvjbns5ljk-zstd-1.5.6/lib'),
          PosixPath('/nix/store/0279i5619p6pixwg6zsb7923z0jpfika-libtiff-4.7.0-bin/lib'),
          PosixPath('/nix/store/5flsv148b6p305i6dcs4w2rldmcw5ada-libtiff-4.7.0/lib'),
          PosixPath('/nix/store/s9kkzplfph8csgjbaz50i926qhc4x1zp-gdk-pixbuf-2.42.12/lib'),
          PosixPath('/nix/store/ks4c00pp71gmay9p8qk969jihn8x1vmi-gsettings-desktop-schemas-47.1/lib'),
          PosixPath('/nix/store/nz3ql1jpmqnykdinl74pyfm4j7v4085j-libICE-1.1.2-dev/lib'),
          PosixPath('/nix/store/sx9b7ky3ff9hyr36131apiassbhvg0kh-libICE-1.1.2/lib'),
          PosixPath('/nix/store/jp6f51kgsz3hxnrvnnczhkcn8zmla2c7-libSM-1.2.5-dev/lib'),
          PosixPath('/nix/store/c09jh4fswqammwyfvqh3gq99ffndfz87-libSM-1.2.5/lib'),
          PosixPath('/nix/store/jvq6ymhgvlx5i8kggk4j221f5bikr0ib-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/8pyxpm0qlbcmm98yl7ffzc6a5svv016d-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/q8n5x0j3nfz42v992f2ja41mz56h2hwv-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/y199a7ci45kwi3zlggq6bjis6x7b5rxp-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/vhb3jn2zvhmy4fsany8xn5cw895dy9rw-libXcursor-1.2.3-dev/lib'),
          PosixPath('/nix/store/02glin2yjx2l0xnmiv3i17hryyjqdxbh-libXcursor-1.2.3/lib'),
          PosixPath('/nix/store/rldb89gk347z2cmlxisrghkdgwb1053p-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/vdw444r2xxnvyhljb9ncgsqraqczma65-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/gqkj3whqdwbh3m5ck2yypxl5bj4r6q1r-libXi-1.8.2-dev/lib'),
          PosixPath('/nix/store/8xrgg7vv2nx5amy6mbvkpr8cjqgzknr5-libXi-1.8.2/lib'),
          PosixPath('/nix/store/i593r0fpiqkzayn2hn8la8dv09r2hg3l-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/73xrpyf9ngd7ap1gz6mqgpbbi4qgm5ib-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/h3bvdaldbfl9lh94yc37pj7rx3z2vvvi-pango-1.56.1-dev/lib'),
          PosixPath('/nix/store/2pagm8kxwj76mp41p502109ylzqq773q-harfbuzz-10.1.0-dev/lib'),
          PosixPath('/nix/store/0cg0c71sj08aq0i1xranriqcv151dcqq-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/pbi8ad51hblmc7a6mm7k2is7bwv04i6x-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/sigq94wmf4plxq6lmj28q5xsyhmq3y7x-harfbuzz-10.1.0/lib'),
          PosixPath('/nix/store/vv7abllsw3ypc6s0ggcz34qx5vqcn962-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/r9mwla6mjlr22xcx5y7ccibcmpsw65jg-libXft-2.3.8/lib'),
          PosixPath('/nix/store/wcqzjphk2a9mvf18jf52pnpwsi4s47bj-pango-1.56.1-bin/lib'),
          PosixPath('/nix/store/x4j5hqyxflyvr323y7zm2syryjzcf0cz-pango-1.56.1/lib'),
          PosixPath('/nix/store/kgbgr8340imy2hchpm432608yiwz8j9z-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/8a6na7jyfg3dr9z7pksijpp832632j98-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/lv8g1fxk142yh51bgww4z3zfki3ks91f-wayland-1.23.1-dev/lib'),
          PosixPath('/nix/store/jqiipccbqs75xvcvw0ylggwxdkfglpy8-wayland-1.23.1/lib'),
          PosixPath('/nix/store/bm4plmy7bh6fmckl1q5gbmmifxbfnmcm-wayland-protocols-1.39/lib'),
          PosixPath('/nix/store/qv860f5mhp5f7zs7b6phsl3ifvk9cdkx-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/d9zxmahgzhp3q99zxycrkmxq01lksskw-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/ps1v609gjv5b07b45zmi1agvmhbjgzbx-cups-2.4.11-dev/lib'),
          PosixPath('/nix/store/ns0fcfirw3mzmn038mca90n8bjj2y7sy-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/jq8xwsvpc3rdkrcybdpm5vzznw2ki4sq-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/2rxwknpri7jyl3sxlq94k3zz2qxr9l3i-cups-2.4.11-lib/lib'),
          PosixPath('/nix/store/rlqh2g71jkz0zspk6rkh0b11chp95byj-cups-2.4.11/lib'),
          PosixPath('/nix/store/qbaqmm44k3dlrklaz9bml687jkqwsd6j-gtk+3-3.24.43/lib'),
          PosixPath('/nix/store/79dfs00ih7ypwrlnxgm2hakv73wcgfvz-libdbusmenu-gtk2-16.04.0/lib'),
          PosixPath('/nix/store/blijkpxvfyvqbg1i3lyj7xld2r6vnh5c-nss-3.101.2-dev/lib'),
          PosixPath('/nix/store/sfjvf9x70z7g11pfv7wrfgy109z2vb1b-nspr-4.36-dev/lib'),
          PosixPath('/nix/store/ang4n5w386ixaklhvlidzqbkpha6myb3-nspr-4.36/lib'),
          PosixPath('/nix/store/rsw05vv0caclcb57d9jlzx2zbqhsppvf-nss-3.101.2/lib'),
          PosixPath('/nix/store/i7db3pjqzprrmrncca2lx0mc4vsvyvsc-systemd-minimal-libs-257.2-dev/lib'),
          PosixPath('/nix/store/9xan7wh7ggxhgnlw8fhv89vab3bbcxa9-systemd-minimal-libs-257.2/lib'),
          PosixPath('/nix/store/q445rxwiic968k333mk23dg56nhvpfhf-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/1bcgrprfwvh8dyxxgnw5kjn7pcbpsfja-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/k0ccjvs1anhawhvrmjbpx7kzjvmzw24m-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/xg8v1qy2812g3zi6dpagqxkr7hscib8i-patchelf-0.18.0-unstable-2025-01-07/lib'),
          PosixPath('/nix/store/f04zhapn8n8w6yrd35s8sd9qmjp8g9ry-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/b9qv2l6dy15jy7pvarzjpn0yl33rdrbc-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/shr47253n0j4c4lpvv6fmlvaq7vfvc3x-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/q84p4jvn5yalz937azdrfbyy32kl5s16-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/4ijy8jbsiqmj37avrk83gn2m903486mr-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/vrkxj51s4a1awh7m4p4f1w29wad5s20m-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/r1jmr26x1xj47c1x800fdyvcpikq3vq9-alsa-lib-1.2.13-dev/lib'),
          PosixPath('/nix/store/crzf75f33p8jaids1brwsqg5psx01g5f-alsa-lib-1.2.13/lib'),
          PosixPath('/nix/store/2229f46f1zrna88bc0hrca5823zh0sjw-dbus-glib-0.112-dev/lib'),
          PosixPath('/nix/store/wpig5y0filazvimab9sq4jqr29n9472n-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/xgc7hmrxmjcqzxv9ck85csk5xx2nhbij-expat-2.6.4-dev/lib'),
          PosixPath('/nix/store/wh44r80xfs54l63xcg1fflvmgbvzbq8a-expat-2.6.4/lib'),
          PosixPath('/nix/store/gimhlpcv0qzrlxqnbwh67ab3x1nvdnxv-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/0mr2annxs94qbs8l0rcmkd5b4mbnbc2h-dbus-1.14.10/lib'),
          PosixPath('/nix/store/ck6zfmyhb81wjq86zy6jxdisf3i89a5x-glib-2.82.4-dev/lib'),
          PosixPath('/nix/store/wvz2wwp4pkm550i9a33yqwmzj4mkqbk4-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/jb442jir0a2x7zsk0d63xb6rh8p280ai-zlib-1.3.1/lib'),
          PosixPath('/nix/store/1nj8bdrc9ws3377gyj5jq3ab9czi94pc-libffi-3.4.6-dev/lib'),
          PosixPath('/nix/store/38q0ckkjzqfghf7ri1906zsl2pbi0bnj-libffi-3.4.6/lib'),
          PosixPath('/nix/store/r48y0ydp5f92if0ribjln4hcg2jkqif5-gettext-0.22.5/lib'),
          PosixPath('/nix/store/ir5078058nmc9rx6w0r4mk7jkzqxjqsz-glibc-iconv-2.40/lib'),
          PosixPath('/nix/store/dhk9rjvrblcbsv68mw32jjlaw9v08j1d-glib-2.82.4-bin/lib'),
          PosixPath('/nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib'),
          PosixPath('/nix/store/jmn9gsc1qj78zyj1p90q7dr0y4f1fi1y-dbus-glib-0.112/lib'),
          PosixPath('/nix/store/98m3c3nw87whaxs843irn5hkb2g6md1y-fuse-2.9.9-dev/lib'),
          PosixPath('/nix/store/arvxw5gj7nvls1r06pxk3z7ihfa0zyf0-fuse-2.9.9/lib'),
          PosixPath('/nix/store/mcs2dnknkcsjbf0kxhfzxr3g46nxqxj2-gtk+3-3.24.43-dev/lib'),
          PosixPath('/nix/store/j9rppcgghyfdfd4hhl3sdrfqk4f8zlyv-at-spi2-core-2.54.1-dev/lib'),
          PosixPath('/nix/store/7mqr7v28fgxwfqbdcw91qq9qlqvl63hx-at-spi2-core-2.54.1/lib'),
          PosixPath('/nix/store/xv9z99xzwl8jsm5469z31pk48d1ia0vv-cairo-1.18.2-dev/lib'),
          PosixPath('/nix/store/vrcj3d2c11sd5cw4d5r17ymbpixqfrf1-fontconfig-2.15.0-dev/lib'),
          PosixPath('/nix/store/9f70v16k4l89g7hfwkyl0gz8hg7ac1qb-freetype-2.13.3-dev/lib'),
          PosixPath('/nix/store/lydcsb0s57gsxyk7s6h8p4sj3s0y47r3-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/hpppxlcfvjzrvvcvhcm47divp65gbwq1-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/vv1w45nb0rfqc6n76s11ip085kg1js86-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/vj4yg07caqph51fihavhin0pak6wj412-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/6h75nd43hbzp7pcan8w5bmqrq33lvhs2-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/hpspriz4p7xa5d8rvb7csz4cm49nsay4-brotli-1.1.0/lib'),
          PosixPath('/nix/store/m7d4d995ihyib6jn59746dyl3kjjdy00-libpng-apng-1.6.43-dev/lib'),
          PosixPath('/nix/store/s4lrk22m2jp6symmx9kk7pcvbim1awq4-libpng-apng-1.6.43/lib'),
          PosixPath('/nix/store/4wv9v4iqai3hmycw9y5iv49bgfcdc6ya-freetype-2.13.3/lib'),
          PosixPath('/nix/store/2ynwbywyaxk4wgl8d3xrb9dzkdzv241x-fontconfig-2.15.0-bin/lib'),
          PosixPath('/nix/store/s6bb63s6k68pzvmr1i43z3yd67jbnizk-fontconfig-2.15.0-lib/lib'),
          PosixPath('/nix/store/s2c7885imhhnfxpkcl1qmprqkv7x8cib-pixman-0.44.2/lib'),
          PosixPath('/nix/store/hhvkyc7wylaxgrrrcxkyn054l82g8ly6-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/64ia61iphq1ciqlvgra9d9rzfgycfy5k-xorgproto-2024.1/lib'),
          PosixPath('/nix/store/4rbsyymddgka5zvc54k8nca1bnjcn9z7-libXau-1.0.12-dev/lib'),
          PosixPath('/nix/store/pjn9a9zvdcdjx08ahvxl0a116d2d6q32-libXau-1.0.12/lib'),
          PosixPath('/nix/store/n3d6zzfmfy6s36s9hadwrp56gvxpiy8g-libXext-1.3.6/lib'),
          PosixPath('/nix/store/gi3ad4r98jk6yfkizddvd6m2mh1r88z1-libXrender-0.9.12-dev/lib'),
          PosixPath('/nix/store/0avg03163r3lfb56rcdwb0fv0dc3zbaj-libX11-1.8.10-dev/lib'),
          PosixPath('/nix/store/lbhmjp3b61g5gy4vy1gb34qsgrgw720d-libxcb-1.17.0-dev/lib'),
          PosixPath('/nix/store/9r75y0673s5h26q5ibhavvw0mxpzpz39-libxcb-1.17.0/lib'),
          PosixPath('/nix/store/80r6vnyb23f84b4jx3qdb9spy3f02akk-libX11-1.8.10/lib'),
          PosixPath('/nix/store/j9j0pkp5yj5r795v6yk3vw1mz4zyc42j-libXrender-0.9.12/lib'),
          PosixPath('/nix/store/an1hxw23bnhfra8a4wn9yf908z1gdj7b-cairo-1.18.2/lib'),
          PosixPath('/nix/store/8ki1yk73jrfkffprgv81fprvwb389akm-fribidi-1.0.16-dev/lib'),
          PosixPath('/nix/store/lyvcdkcha9k328nmc8lwfnj1x59sxpki-fribidi-1.0.16/lib'),
          PosixPath('/nix/store/w9hjl2hk09xdrvjr98b1gvk790d8820d-gdk-pixbuf-2.42.12-dev/lib'),
          PosixPath('/nix/store/8f3g0crdy6a89jm7w6lyrfi7ic93rgw9-libtiff-4.7.0-dev/lib'),
          PosixPath('/nix/store/cz61q4fa4wz6pdqyda97yjlh72729mb9-libdeflate-1.23/lib'),
          PosixPath('/nix/store/r6l7p1j1fl4syzcxi7qchph2s7n0bgx6-libjpeg-turbo-3.0.4-dev/lib'),
          PosixPath('/nix/store/94wc540k8sdwvzbd18cqgp3v26rsqzad-libjpeg-turbo-3.0.4-bin/lib'),
          PosixPath('/nix/store/r8wi7x5qmr3ld2jj4bqk11gwf585z10a-libjpeg-turbo-3.0.4/lib'),
          PosixPath('/nix/store/5cvdw61bmh4vzxssqs2s2whsrrm5kpsa-libwebp-1.5.0/lib'),
          PosixPath('/nix/store/66xyqiqgl95hvdwc0mhzynwkplvzkbjw-xz-5.6.3-dev/lib'),
          PosixPath('/nix/store/rrv4bd5i7rp2m7j8ix4kl8bzijhh8gd3-xz-5.6.3-bin/lib'),
          PosixPath('/nix/store/s9qwscklmg3a6r5mda34f8iyrv8dmail-xz-5.6.3/lib'),
          PosixPath('/nix/store/dlwar8yval6cqyln15p6i3flg268v22a-zstd-1.5.6-dev/lib'),
          PosixPath('/nix/store/41ahrjgcrncfknqj1kzzhyqg2s7sagcm-zstd-1.5.6-bin/lib'),
          PosixPath('/nix/store/b2sdg3i6z4llcfmz1wm246hvjbns5ljk-zstd-1.5.6/lib'),
          PosixPath('/nix/store/0279i5619p6pixwg6zsb7923z0jpfika-libtiff-4.7.0-bin/lib'),
          PosixPath('/nix/store/5flsv148b6p305i6dcs4w2rldmcw5ada-libtiff-4.7.0/lib'),
          PosixPath('/nix/store/s9kkzplfph8csgjbaz50i926qhc4x1zp-gdk-pixbuf-2.42.12/lib'),
          PosixPath('/nix/store/ks4c00pp71gmay9p8qk969jihn8x1vmi-gsettings-desktop-schemas-47.1/lib'),
          PosixPath('/nix/store/nz3ql1jpmqnykdinl74pyfm4j7v4085j-libICE-1.1.2-dev/lib'),
          PosixPath('/nix/store/sx9b7ky3ff9hyr36131apiassbhvg0kh-libICE-1.1.2/lib'),
          PosixPath('/nix/store/jp6f51kgsz3hxnrvnnczhkcn8zmla2c7-libSM-1.2.5-dev/lib'),
          PosixPath('/nix/store/c09jh4fswqammwyfvqh3gq99ffndfz87-libSM-1.2.5/lib'),
          PosixPath('/nix/store/jvq6ymhgvlx5i8kggk4j221f5bikr0ib-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/8pyxpm0qlbcmm98yl7ffzc6a5svv016d-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/q8n5x0j3nfz42v992f2ja41mz56h2hwv-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/y199a7ci45kwi3zlggq6bjis6x7b5rxp-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/vhb3jn2zvhmy4fsany8xn5cw895dy9rw-libXcursor-1.2.3-dev/lib'),
          PosixPath('/nix/store/02glin2yjx2l0xnmiv3i17hryyjqdxbh-libXcursor-1.2.3/lib'),
          PosixPath('/nix/store/rldb89gk347z2cmlxisrghkdgwb1053p-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/vdw444r2xxnvyhljb9ncgsqraqczma65-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/gqkj3whqdwbh3m5ck2yypxl5bj4r6q1r-libXi-1.8.2-dev/lib'),
          PosixPath('/nix/store/8xrgg7vv2nx5amy6mbvkpr8cjqgzknr5-libXi-1.8.2/lib'),
          PosixPath('/nix/store/i593r0fpiqkzayn2hn8la8dv09r2hg3l-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/73xrpyf9ngd7ap1gz6mqgpbbi4qgm5ib-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/h3bvdaldbfl9lh94yc37pj7rx3z2vvvi-pango-1.56.1-dev/lib'),
          PosixPath('/nix/store/2pagm8kxwj76mp41p502109ylzqq773q-harfbuzz-10.1.0-dev/lib'),
          PosixPath('/nix/store/0cg0c71sj08aq0i1xranriqcv151dcqq-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/pbi8ad51hblmc7a6mm7k2is7bwv04i6x-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/sigq94wmf4plxq6lmj28q5xsyhmq3y7x-harfbuzz-10.1.0/lib'),
          PosixPath('/nix/store/vv7abllsw3ypc6s0ggcz34qx5vqcn962-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/r9mwla6mjlr22xcx5y7ccibcmpsw65jg-libXft-2.3.8/lib'),
          PosixPath('/nix/store/wcqzjphk2a9mvf18jf52pnpwsi4s47bj-pango-1.56.1-bin/lib'),
          PosixPath('/nix/store/x4j5hqyxflyvr323y7zm2syryjzcf0cz-pango-1.56.1/lib'),
          PosixPath('/nix/store/kgbgr8340imy2hchpm432608yiwz8j9z-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/8a6na7jyfg3dr9z7pksijpp832632j98-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/lv8g1fxk142yh51bgww4z3zfki3ks91f-wayland-1.23.1-dev/lib'),
          PosixPath('/nix/store/jqiipccbqs75xvcvw0ylggwxdkfglpy8-wayland-1.23.1/lib'),
          PosixPath('/nix/store/bm4plmy7bh6fmckl1q5gbmmifxbfnmcm-wayland-protocols-1.39/lib'),
          PosixPath('/nix/store/qv860f5mhp5f7zs7b6phsl3ifvk9cdkx-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/d9zxmahgzhp3q99zxycrkmxq01lksskw-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/ps1v609gjv5b07b45zmi1agvmhbjgzbx-cups-2.4.11-dev/lib'),
          PosixPath('/nix/store/ns0fcfirw3mzmn038mca90n8bjj2y7sy-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/jq8xwsvpc3rdkrcybdpm5vzznw2ki4sq-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/2rxwknpri7jyl3sxlq94k3zz2qxr9l3i-cups-2.4.11-lib/lib'),
          PosixPath('/nix/store/rlqh2g71jkz0zspk6rkh0b11chp95byj-cups-2.4.11/lib'),
          PosixPath('/nix/store/qbaqmm44k3dlrklaz9bml687jkqwsd6j-gtk+3-3.24.43/lib'),
          PosixPath('/nix/store/79dfs00ih7ypwrlnxgm2hakv73wcgfvz-libdbusmenu-gtk2-16.04.0/lib'),
          PosixPath('/nix/store/blijkpxvfyvqbg1i3lyj7xld2r6vnh5c-nss-3.101.2-dev/lib'),
          PosixPath('/nix/store/sfjvf9x70z7g11pfv7wrfgy109z2vb1b-nspr-4.36-dev/lib'),
          PosixPath('/nix/store/ang4n5w386ixaklhvlidzqbkpha6myb3-nspr-4.36/lib'),
          PosixPath('/nix/store/rsw05vv0caclcb57d9jlzx2zbqhsppvf-nss-3.101.2/lib'),
          PosixPath('/nix/store/i7db3pjqzprrmrncca2lx0mc4vsvyvsc-systemd-minimal-libs-257.2-dev/lib'),
          PosixPath('/nix/store/9xan7wh7ggxhgnlw8fhv89vab3bbcxa9-systemd-minimal-libs-257.2/lib')],
 'paths': [PosixPath('/nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9')],
 'recursive': True,
 'runtime_dependencies': []}
searching for dependencies of /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/libffmpeg.so
searching for dependencies of /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/libnode.so
    libgcc_s.so.1 -> found: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/pcloud
searching for dependencies of /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/pcloud
    libnode.so -> found: /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app
    libgtk-3.so.0 -> found: /nix/store/qbaqmm44k3dlrklaz9bml687jkqwsd6j-gtk+3-3.24.43/lib
    libgdk-3.so.0 -> found: /nix/store/qbaqmm44k3dlrklaz9bml687jkqwsd6j-gtk+3-3.24.43/lib
    libpangocairo-1.0.so.0 -> found: /nix/store/x4j5hqyxflyvr323y7zm2syryjzcf0cz-pango-1.56.1/lib
    libpango-1.0.so.0 -> found: /nix/store/x4j5hqyxflyvr323y7zm2syryjzcf0cz-pango-1.56.1/lib
    libatk-1.0.so.0 -> found: /nix/store/7mqr7v28fgxwfqbdcw91qq9qlqvl63hx-at-spi2-core-2.54.1/lib
    libcairo.so.2 -> found: /nix/store/an1hxw23bnhfra8a4wn9yf908z1gdj7b-cairo-1.18.2/lib
    libgdk_pixbuf-2.0.so.0 -> found: /nix/store/s9kkzplfph8csgjbaz50i926qhc4x1zp-gdk-pixbuf-2.42.12/lib
    libgio-2.0.so.0 -> found: /nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/7mqr7v28fgxwfqbdcw91qq9qlqvl63hx-at-spi2-core-2.54.1/lib
    libdbus-1.so.3 -> found: /nix/store/gimhlpcv0qzrlxqnbwh67ab3x1nvdnxv-dbus-1.14.10-lib/lib
    libX11-xcb.so.1 -> found: /nix/store/80r6vnyb23f84b4jx3qdb9spy3f02akk-libX11-1.8.10/lib
    libxcb.so.1 -> found: /nix/store/9r75y0673s5h26q5ibhavvw0mxpzpz39-libxcb-1.17.0/lib
    libXi.so.6 -> found: /nix/store/8xrgg7vv2nx5amy6mbvkpr8cjqgzknr5-libXi-1.8.2/lib
    libXcursor.so.1 -> found: /nix/store/02glin2yjx2l0xnmiv3i17hryyjqdxbh-libXcursor-1.2.3/lib
    libXdamage.so.1 -> found: /nix/store/vdw444r2xxnvyhljb9ncgsqraqczma65-libXdamage-1.1.6/lib
    libXrandr.so.2 -> found: /nix/store/73xrpyf9ngd7ap1gz6mqgpbbi4qgm5ib-libXrandr-1.5.4/lib
    libXcomposite.so.1 -> found: /nix/store/y199a7ci45kwi3zlggq6bjis6x7b5rxp-libXcomposite-0.4.6/lib
    libXext.so.6 -> found: /nix/store/n3d6zzfmfy6s36s9hadwrp56gvxpiy8g-libXext-1.3.6/lib
    libXfixes.so.3 -> found: /nix/store/q8n5x0j3nfz42v992f2ja41mz56h2hwv-libXfixes-6.0.1/lib
    libXrender.so.1 -> found: /nix/store/j9j0pkp5yj5r795v6yk3vw1mz4zyc42j-libXrender-0.9.12/lib
    libX11.so.6 -> found: /nix/store/80r6vnyb23f84b4jx3qdb9spy3f02akk-libX11-1.8.10/lib
    libXtst.so.6 -> found: /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib
    libXss.so.1 -> found: /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib
    libglib-2.0.so.0 -> found: /nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
    libnss3.so -> found: /nix/store/rsw05vv0caclcb57d9jlzx2zbqhsppvf-nss-3.101.2/lib
    libnssutil3.so -> found: /nix/store/rsw05vv0caclcb57d9jlzx2zbqhsppvf-nss-3.101.2/lib
    libsmime3.so -> found: /nix/store/rsw05vv0caclcb57d9jlzx2zbqhsppvf-nss-3.101.2/lib
    libnspr4.so -> found: /nix/store/ang4n5w386ixaklhvlidzqbkpha6myb3-nspr-4.36/lib
    libffmpeg.so -> found: /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app
    libasound.so.2 -> found: /nix/store/crzf75f33p8jaids1brwsqg5psx01g5f-alsa-lib-1.2.13/lib
    libcups.so.2 -> found: /nix/store/2rxwknpri7jyl3sxlq94k3zz2qxr9l3i-cups-2.4.11-lib/lib
    libfontconfig.so.1 -> found: /nix/store/s6bb63s6k68pzvmr1i43z3yd67jbnizk-fontconfig-2.15.0-lib/lib
    libexpat.so.1 -> found: /nix/store/wh44r80xfs54l63xcg1fflvmgbvzbq8a-expat-2.6.4/lib
    libgcc_s.so.1 -> found: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app:/nix/store/qbaqmm44k3dlrklaz9bml687jkqwsd6j-gtk+3-3.24.43/lib:/nix/store/x4j5hqyxflyvr323y7zm2syryjzcf0cz-pango-1.56.1/lib:/nix/store/7mqr7v28fgxwfqbdcw91qq9qlqvl63hx-at-spi2-core-2.54.1/lib:/nix/store/an1hxw23bnhfra8a4wn9yf908z1gdj7b-cairo-1.18.2/lib:/nix/store/s9kkzplfph8csgjbaz50i926qhc4x1zp-gdk-pixbuf-2.42.12/lib:/nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib:/nix/store/gimhlpcv0qzrlxqnbwh67ab3x1nvdnxv-dbus-1.14.10-lib/lib:/nix/store/80r6vnyb23f84b4jx3qdb9spy3f02akk-libX11-1.8.10/lib:/nix/store/9r75y0673s5h26q5ibhavvw0mxpzpz39-libxcb-1.17.0/lib:/nix/store/8xrgg7vv2nx5amy6mbvkpr8cjqgzknr5-libXi-1.8.2/lib:/nix/store/02glin2yjx2l0xnmiv3i17hryyjqdxbh-libXcursor-1.2.3/lib:/nix/store/vdw444r2xxnvyhljb9ncgsqraqczma65-libXdamage-1.1.6/lib:/nix/store/73xrpyf9ngd7ap1gz6mqgpbbi4qgm5ib-libXrandr-1.5.4/lib:/nix/store/y199a7ci45kwi3zlggq6bjis6x7b5rxp-libXcomposite-0.4.6/lib:/nix/store/n3d6zzfmfy6s36s9hadwrp56gvxpiy8g-libXext-1.3.6/lib:/nix/store/q8n5x0j3nfz42v992f2ja41mz56h2hwv-libXfixes-6.0.1/lib:/nix/store/j9j0pkp5yj5r795v6yk3vw1mz4zyc42j-libXrender-0.9.12/lib:/nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib:/nix/store/rsw05vv0caclcb57d9jlzx2zbqhsppvf-nss-3.101.2/lib:/nix/store/ang4n5w386ixaklhvlidzqbkpha6myb3-nspr-4.36/lib:/nix/store/crzf75f33p8jaids1brwsqg5psx01g5f-alsa-lib-1.2.13/lib:/nix/store/2rxwknpri7jyl3sxlq94k3zz2qxr9l3i-cups-2.4.11-lib/lib:/nix/store/s6bb63s6k68pzvmr1i43z3yd67jbnizk-fontconfig-2.15.0-lib/lib:/nix/store/wh44r80xfs54l63xcg1fflvmgbvzbq8a-expat-2.6.4/lib:/nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib/libXss.so.1
    libX11.so.6 -> found: /nix/store/80r6vnyb23f84b4jx3qdb9spy3f02akk-libX11-1.8.10/lib
    libXext.so.6 -> found: /nix/store/n3d6zzfmfy6s36s9hadwrp56gvxpiy8g-libXext-1.3.6/lib
setting RPATH to: /nix/store/80r6vnyb23f84b4jx3qdb9spy3f02akk-libX11-1.8.10/lib:/nix/store/n3d6zzfmfy6s36s9hadwrp56gvxpiy8g-libXext-1.3.6/lib
searching for dependencies of /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib/libXtst.so.6
    libX11.so.6 -> found: /nix/store/80r6vnyb23f84b4jx3qdb9spy3f02akk-libX11-1.8.10/lib
    libXext.so.6 -> found: /nix/store/n3d6zzfmfy6s36s9hadwrp56gvxpiy8g-libXext-1.3.6/lib
setting RPATH to: /nix/store/80r6vnyb23f84b4jx3qdb9spy3f02akk-libX11-1.8.10/lib:/nix/store/n3d6zzfmfy6s36s9hadwrp56gvxpiy8g-libXext-1.3.6/lib
searching for dependencies of /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib/libappindicator.so.1
    libindicator.so.7 -> found: /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib
    libdbusmenu-gtk.so.4 -> found: /nix/store/79dfs00ih7ypwrlnxgm2hakv73wcgfvz-libdbusmenu-gtk2-16.04.0/lib
    libdbusmenu-glib.so.4 -> found: /nix/store/79dfs00ih7ypwrlnxgm2hakv73wcgfvz-libdbusmenu-gtk2-16.04.0/lib
    libgtk-x11-2.0.so.0 -> found: /nix/store/acpyknsiijp6yn4r8nzdm1mrfgdmv5p6-gtk+-2.24.33/lib
    libgio-2.0.so.0 -> found: /nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
    libglib-2.0.so.0 -> found: /nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
setting RPATH to: /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib:/nix/store/79dfs00ih7ypwrlnxgm2hakv73wcgfvz-libdbusmenu-gtk2-16.04.0/lib:/nix/store/acpyknsiijp6yn4r8nzdm1mrfgdmv5p6-gtk+-2.24.33/lib:/nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
searching for dependencies of /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib/libgconf-2.so.4
    libgmodule-2.0.so.0 -> found: /nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
    libdbus-glib-1.so.2 -> found: /nix/store/jmn9gsc1qj78zyj1p90q7dr0y4f1fi1y-dbus-glib-0.112/lib
    libdbus-1.so.3 -> found: /nix/store/gimhlpcv0qzrlxqnbwh67ab3x1nvdnxv-dbus-1.14.10-lib/lib
    libgobject-2.0.so.0 -> found: /nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
    libglib-2.0.so.0 -> found: /nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
setting RPATH to: /nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib:/nix/store/jmn9gsc1qj78zyj1p90q7dr0y4f1fi1y-dbus-glib-0.112/lib:/nix/store/gimhlpcv0qzrlxqnbwh67ab3x1nvdnxv-dbus-1.14.10-lib/lib
searching for dependencies of /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib/libindicator.so.7
    libgtk-x11-2.0.so.0 -> found: /nix/store/acpyknsiijp6yn4r8nzdm1mrfgdmv5p6-gtk+-2.24.33/lib
    libgdk_pixbuf-2.0.so.0 -> found: /nix/store/s9kkzplfph8csgjbaz50i926qhc4x1zp-gdk-pixbuf-2.42.12/lib
    libgmodule-2.0.so.0 -> found: /nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
    libgio-2.0.so.0 -> found: /nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
    libglib-2.0.so.0 -> found: /nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
setting RPATH to: /nix/store/acpyknsiijp6yn4r8nzdm1mrfgdmv5p6-gtk+-2.24.33/lib:/nix/store/s9kkzplfph8csgjbaz50i926qhc4x1zp-gdk-pixbuf-2.42.12/lib:/nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
searching for dependencies of /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/lib/libnotify.so.4
    libgdk_pixbuf-2.0.so.0 -> found: /nix/store/s9kkzplfph8csgjbaz50i926qhc4x1zp-gdk-pixbuf-2.42.12/lib
    libgio-2.0.so.0 -> found: /nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
    libglib-2.0.so.0 -> found: /nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
setting RPATH to: /nix/store/s9kkzplfph8csgjbaz50i926qhc4x1zp-gdk-pixbuf-2.42.12/lib:/nix/store/havggkqdmg0hab2lmgdpjljni5ms8n9q-glib-2.82.4/lib
searching for dependencies of /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/app/libs/libpcloudcc_lib.so
    libfuse.so.2 -> found: /nix/store/arvxw5gj7nvls1r06pxk3z7ihfa0zyf0-fuse-2.9.9/lib
    libudev.so.1 -> found: /nix/store/9xan7wh7ggxhgnlw8fhv89vab3bbcxa9-systemd-minimal-libs-257.2/lib
    libz.so.1 -> found: /nix/store/jb442jir0a2x7zsk0d63xb6rh8p280ai-zlib-1.3.1/lib
    libstdc++.so.6 -> found: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib/../lib64
    libgcc_s.so.1 -> found: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/arvxw5gj7nvls1r06pxk3z7ihfa0zyf0-fuse-2.9.9/lib:/nix/store/9xan7wh7ggxhgnlw8fhv89vab3bbcxa9-systemd-minimal-libs-257.2/lib:/nix/store/jb442jir0a2x7zsk0d63xb6rh8p280ai-zlib-1.3.1/lib:/nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib/../lib64:/nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/app/libs/libpcloudcc_lib_dbg.so
    libfuse.so.2 -> found: /nix/store/arvxw5gj7nvls1r06pxk3z7ihfa0zyf0-fuse-2.9.9/lib
    libudev.so.1 -> found: /nix/store/9xan7wh7ggxhgnlw8fhv89vab3bbcxa9-systemd-minimal-libs-257.2/lib
    libz.so.1 -> found: /nix/store/jb442jir0a2x7zsk0d63xb6rh8p280ai-zlib-1.3.1/lib
    libstdc++.so.6 -> found: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib/../lib64
    libgcc_s.so.1 -> found: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/arvxw5gj7nvls1r06pxk3z7ihfa0zyf0-fuse-2.9.9/lib:/nix/store/9xan7wh7ggxhgnlw8fhv89vab3bbcxa9-systemd-minimal-libs-257.2/lib:/nix/store/jb442jir0a2x7zsk0d63xb6rh8p280ai-zlib-1.3.1/lib:/nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib/../lib64:/nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/node_modules/ffi/build/Release/ffi_bindings.node
    libstdc++.so.6 -> found: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib/../lib64
    libgcc_s.so.1 -> found: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib/../lib64:/nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/resources/app/node_modules/ref/build/Release/binding.node
    libstdc++.so.6 -> found: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib/../lib64
    libgcc_s.so.1 -> found: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib/../lib64:/nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
ERROR: noBrokenSymlinks: the symlink /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/pcloud.png points to a missing target /nix/store/3k561yhglgjmrs6qkiyqk49iwr79ql15-pcloud-1.14.9/app/usr/share/icons/hicolor/512x512/apps/pcloud.png
ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
```

### Additional context

I can't find any Hydra job searching for `pcloud`. No issue finding jobs for other packages.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 25.05 (Warbler), 25.05.20250204.799ba5b`                                                             - multi-user?: `yes`                                                                                                                  - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/k8nkf470zpidpa5nh76lh2x6rxfzpwa4-source`

### Notify maintainers

@patryk27
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380176
