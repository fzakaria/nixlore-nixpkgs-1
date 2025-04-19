From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] share-preview: 0.5.0 -> 1.0.0
Date: Sat, 19 Apr 2025 02:56:51 +0000
Message-ID: <399919.c2816484828@nixpkgs.nixlore.dev>
In-Reply-To: <399919@nixpkgs.nixlore.dev>
References: <399919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399919#issuecomment-2816484828
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`x86_64-linux`

```
error: failed to run custom build command for `libadwaita-sys v0.7.2`

Caused by:
  process didn't exit successfully: `/build/source/build/target/release/build/libadwaita-sys-dc16c3fbb83a1f68/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=/build/share-preview-1.0.0-vendor/libadwaita-sys-0.7.2/Cargo.toml
  cargo:rerun-if-env-changed=LIBADWAITA_1_NO_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:warning=
  pkg-config exited with status code 1
  > PKG_CONFIG_PATH=/nix/store/wk9dis3qy53q4qlwrij03xh8y1g38szy-gtk4-4.16.12-dev/lib/pkgconfig:/nix/store/8r8dhwxhpz5g7y7hc62ha7v3wgxmgjnf-cairo-1.18.2-de>

  The system library `libadwaita-1` required by crate `libadwaita-sys` was not found.
  The file `libadwaita-1.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/wk9dis3qy53q4qlwrij03xh8y1g38szy-gtk4-4.16.12-dev/lib/pkgconfig
      - /nix/store/8r8dhwxhpz5g7y7hc62ha7v3wgxmgjnf-cairo-1.18.2-dev/lib/pkgconfig
      - /nix/store/y89k7mk8jw2dpydazgv7kpzlyfy0w5is-fontconfig-2.16.0-dev/lib/pkgconfig
      - /nix/store/71wylr6y7386imqjch2pr1p8d5ipr0hf-freetype-2.13.3-dev/lib/pkgconfig
      - /nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/lib/pkgconfig
      - /nix/store/6fhnfnsk5157p73bpgpavj0zhwp4yjfx-bzip2-1.0.8-dev/lib/pkgconfig
      - /nix/store/jfn2f8kcymqbdw7ck9yv0l3annfa7hdc-brotli-1.1.0-dev/lib/pkgconfig
      - /nix/store/nxby6dml33ybn8fg8ylwqsklwsr31iv6-libpng-apng-1.6.46-dev/lib/pkgconfig
      - /nix/store/76khkhc5gwxihxy15y2i9bf0dnmlma6j-pixman-0.44.2/lib/pkgconfig
      - /nix/store/i3gs73wsi3ipxia6wnr7d1f9m3yfwp9h-libXext-1.3.6-dev/lib/pkgconfig
      - /nix/store/i8nr187cpkkhfbm386ixx7s6qfwv16w1-xorgproto-2024.1/share/pkgconfig
      - /nix/store/3mkiczz0mcgaqxbywxz5nxk9n0620kbj-libXau-1.0.12-dev/lib/pkgconfig
      - /nix/store/8544461shwl3akrzfnnalh8jfh40inws-libXrender-0.9.12-dev/lib/pkgconfig
      - /nix/store/ig58h78x5165r3xr16qjc57m64kv9lny-libX11-1.8.12-dev/lib/pkgconfig
      - /nix/store/1hfnkc7pxnqly20ghfhs03lp10mchbsg-libxcb-1.17.0-dev/lib/pkgconfig
      - /nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/lib/pkgconfig
      - /nix/store/fzvgdibcb218xby450sinqfdkbk2gdp5-libffi-3.4.7-dev/lib/pkgconfig
      - /nix/store/gfvqh269a8q7axs7qv4z5ir46x7rwifk-gdk-pixbuf-2.42.12-dev/lib/pkgconfig
      - /nix/store/gxraxc262r6z0d7bqjq97sqwp7zg9zps-libtiff-4.7.0-dev/lib/pkgconfig
      - /nix/store/dqmfkbr55ad17cpw4djx076f1shdhzpp-libdeflate-1.23/lib/pkgconfig
      - /nix/store/jbiswghsxac3jlc2bhw4x0iq3bmj6kwv-libjpeg-turbo-3.0.4-dev/lib/pkgconfig
      - /nix/store/97mi2kknwkpj2nj29ny76m3bdyi07v2n-libwebp-1.5.0/lib/pkgconfig
      - /nix/store/a9a7h2847hn9q6cb35nimm7m01nvfskg-xz-5.8.1-dev/lib/pkgconfig
      - /nix/store/c0m64m8ab22wqjs0wmml93my3dc1264l-zstd-1.5.7-dev/lib/pkgconfig
      - /nix/store/rwz7zs82gil9g815nqf4az1hxlk3mcs9-graphene-1.10.8-dev/lib/pkgconfig
      - /nix/store/8s41s33dgy5iy4a6ylfv600id9ff2ay9-pango-1.56.2-dev/lib/pkgconfig
      - /nix/store/xf741shka5arzz4827rxzxwkqshllc6v-harfbuzz-10.2.0-dev/lib/pkgconfig
      - /nix/store/h67nsdvnqgqcxwv0lxv9cj4dvbv21g1g-graphite2-1.3.14-dev/lib/pkgconfig
      - /nix/store/gnnhwzc5fcsb7cjbpikkh3mhvjiq1nf2-libXft-2.3.8-dev/lib/pkgconfig
      - /nix/store/1gp36aay74yndg9a4rcvhg0wwgirc45z-wayland-1.23.1-dev/lib/pkgconfig
      - /nix/store/7yf5z04a76byvrziwnpi7dnym1gmabi1-vulkan-loader-1.4.309.0-dev/lib/pkgconfig
      - /nix/store/b5qggi3ys4h56yrywd1p406ib5i96ygr-gsettings-desktop-schemas-47.1/share/pkgconfig
      - /nix/store/yjj2cvr4wjdgha8ws4imnfl12irijrrd-librsvg-2.59.2-dev/lib/pkgconfig
      - /nix/store/0q79izj3iwazs7lp2h8i26krh47gxds3-libadwaita-1.6.4-dev/lib/pkgconfig
      - /nix/store/nc9ff8vycyr77dwdk3vh2972f73dnqlq-openssl-3.4.1-dev/lib/pkgconfig

  HINT: you may need to install a package such as libadwaita-1, libadwaita-1-dev or libadwaita-1-devel.

warning: build failed, waiting for other jobs to finish...
[27/28] Merging translations for data/com.rafaelmardojai.SharePreview.metainfo.xml
FAILED: src/share-preview 
/bin/sh /build/source/build-aux/cargo.sh /build/source/build /build/source src/share-preview '' share-preview
ninja: build stopped: subcommand failed.
```
