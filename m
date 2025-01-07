From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fractal v9
Date: Tue, 07 Jan 2025 08:03:29 +0000
Message-ID: <371718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371718
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior on NixOS 24.11:

`nix-shell -p fractal`

## Build log
```
building the system configuration...
error: builder for '/nix/store/swjdajv16x9bc63gdy9444zmrhk62awp-fractal-9.drv' failed with exit code 1;
       last 25 log lines:
       >    Compiling rqrr v0.8.0
       >    Compiling gstreamer-pbutils v0.23.2
       >    Compiling gettext-rs v0.7.2
       >    Compiling glycin v2.0.1
       >    Compiling sourceview5 v0.9.1
       >    Compiling libadwaita v0.7.0
       >    Compiling gstreamer-play v0.23.2
       >    Compiling libshumate v0.6.0
       >    Compiling gstreamer-app v0.23.2
       >    Compiling geo-uri v0.2.2
       >    Compiling ashpd v0.9.2
       >    Compiling oo7 v0.3.3
       >    Compiling webp v0.3.0
       >    Compiling secular v1.0.1
       >    Compiling linkify v0.10.0
       >    Compiling djb_hash v0.1.3
       >    Compiling fractal v9.0.0 (/build/source)
       > error: could not compile `fractal` (bin "fractal")
       >
       > Caused by:
       >   process didn't exit successfully: `rustc --crate-name fractal --edition=2021 src/main.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type bin --emit=dep-info,link -C opt-level=3 -C lto=thin -C codegen-units=1 -C debuginfo=2 --check-cfg 'cfg(docsrs)' --check-cfg 'cfg(feature, values())' -C metadata=da2b9fa6722251f9 -C extra-filename=-da2b9fa6722251f9 --out-dir /build/source/build/src/release/deps -C linker=/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/cc -L dependency=/build/source/build/src/release/deps --extern ashpd=/build/source/build/src/release/deps/libashpd-c31ad5b0775cc898.rlib --extern djb_hash=/build/source/build/src/release/deps/libdjb_hash-0237966141e21b98.rlib --extern futures_channel=/build/source/build/src/release/deps/libfutures_channel-f9e1d3ae1e63e675.rlib --extern futures_util=/build/source/build/src/release/deps/libfutures_util-307dee29f9bbd51a.rlib --extern geo_uri=/build/source/build/src/release/deps/libgeo_uri-1bfd9f249ad832e8.rlib --extern gettextrs=/build/source/build/src/release/deps/libgettextrs-deefe503f02a31fb.rlib --extern glycin=/build/source/build/src/release/deps/libglycin-8f6ee4ad0adc4c66.rlib --extern gst_gtk=/build/source/build/src/release/deps/libgstgtk4-44f01f1c52f4d6a4.rlib --extern gst=/build/source/build/src/release/deps/libgstreamer-c12266298f3e49f9.rlib --extern gst_app=/build/source/build/src/release/deps/libgstreamer_app-72798b909a808ef4.rlib --extern gst_base=/build/source/build/src/release/deps/libgstreamer_base-d1e1d582b0a28b29.rlib --extern gst_pbutils=/build/source/build/src/release/deps/libgstreamer_pbutils-63f9e90b791dad5b.rlib --extern gst_play=/build/source/build/src/release/deps/libgstreamer_play-a673058cbe5c7e37.rlib --extern gst_video=/build/source/build/src/release/deps/libgstreamer_video-46bbd46366547912.rlib --extern gtk=/build/source/build/src/release/deps/libgtk4-bb25fbfdbbf4273d.rlib --extern image=/build/source/build/src/release/deps/libimage-70806e542ba05b7e.rlib --extern indexmap=/build/source/build/src/release/deps/libindexmap-be7d6d308acbd578.rlib --extern adw=/build/source/build/src/release/deps/liblibadwaita-22b9e41d255239af.rlib --extern shumate=/build/source/build/src/release/deps/liblibshumate-4f9015048b088056.rlib --extern linkify=/build/source/build/src/release/deps/liblinkify-4521fdb0992142d2.rlib --extern matrix_sdk=/build/source/build/src/release/deps/libmatrix_sdk-d3fe4d01acdba6f3.rlib --extern matrix_sdk_ui=/build/source/build/src/release/deps/libmatrix_sdk_ui-6d26a88cd970befa.rlib --extern mime=/build/source/build/src/release/deps/libmime-c31f5aecd842a6c3.rlib --extern mime_guess=/build/source/build/src/release/deps/libmime_guess-e6a60efa961ea471.rlib --extern once_cell=/build/source/build/src/release/deps/libonce_cell-126355195883458d.rlib --extern oo7=/build/source/build/src/release/deps/liboo7-f2e95653a7d54c77.rlib --extern pulldown_cmark=/build/source/build/src/release/deps/libpulldown_cmark-93ce6dc61841d546.rlib --extern qrcode=/build/source/build/src/release/deps/libqrcode-5608925146ccb78e.rlib --extern rand=/build/source/build/src/release/deps/librand-cda3f0637c30127b.rlib --extern regex=/build/source/build/src/release/deps/libregex-39937cc952d3facd.rlib --extern rmp_serde=/build/source/build/src/release/deps/librmp_serde-2312f32715d1980f.rlib --extern rqrr=/build/source/build/src/release/deps/librqrr-d44795c8987735cf.rlib --extern ruma=/build/source/build/src/release/deps/libruma-7980a5172130fbf9.rlib --extern secular=/build/source/build/src/release/deps/libsecular-be27d5835e98776b.rlib --extern serde=/build/source/build/src/release/deps/libserde-b53cdb1052ff932f.rlib --extern serde_json=/build/source/build/src/release/deps/libserde_json-3489b692e12bbd2c.rlib --extern sourceview=/build/source/build/src/release/deps/libsourceview5-4ec87fa12160919c.rlib --extern strum=/build/source/build/src/release/deps/libstrum-0c26724dc267e9db.rlib --extern thiserror=/build/source/build/src/release/deps/libthiserror-ea9f0c125a47dc98.rlib --extern tld=/build/source/build/src/release/deps/libtld-ece29542ac4edb44.rlib --extern tokio=/build/source/build/src/release/deps/libtokio-df76961b827405f1.rlib --extern tokio_stream=/build/source/build/src/release/deps/libtokio_stream-7df840bf488466e8.rlib --extern tracing=/build/source/build/src/release/deps/libtracing-0a4c46fba37ea083.rlib --extern tracing_subscriber=/build/source/build/src/release/deps/libtracing_subscriber-55acf64a0828110f.rlib --extern url=/build/source/build/src/release/deps/liburl-9fa1bafea1bf82ed.rlib --extern webp=/build/source/build/src/release/deps/libwebp-a9d48bd765e86669.rlib -C target-feature=-crt-static -L native=/build/source/build/src/release/build/libspa-1a893b02e4110609/out -L native=/nix/store/xpv0fmpvkq264pkc8x4kcwn7vrrxsjhf-pipewire-1.2.6/lib -L native=/build/source/build/src/release/build/libspa-sys-31a127e595f31cf1/out -L native=/nix/store/xpv0fmpvkq264pkc8x4kcwn7vrrxsjhf-pipewire-1.2.6/lib -L native=/nix/store/9l20xx4bw18qgkicjcrsfx7vfykp9m8h-cairo-1.18.2/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/9l20xx4bw18qgkicjcrsfx7vfykp9m8h-cairo-1.18.2/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/alnzmaf07kv3dl4017vrzqngay5rx904-gdk-pixbuf-2.42.12/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/dp2c6lh3mj8kx1l1520ackwjw8y9r400-gtk4-4.16.3/lib -L native=/nix/store/9l20xx4bw18qgkicjcrsfx7vfykp9m8h-cairo-1.18.2/lib -L native=/nix/store/alnzmaf07kv3dl4017vrzqngay5rx904-gdk-pixbuf-2.42.12/lib -L native=/nix/store/n09dlj6kskvjy08h8bhsd2vv2jp98b1i-graphene-1.10.8/lib -L native=/nix/store/vy93rplabj9l70a098rvp52ni9bg476v-pango-1.54.0/lib -L native=/nix/store/yxgc37sx1a0fswq3hvvld54491ryx6sf-harfbuzz-10.0.1/lib -L native=/nix/store/jwi3dpgv4xn6830q08vcdhph6h8n3zrr-vulkan-loader-1.3.296.0/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/vy93rplabj9l70a098rvp52ni9bg476v-pango-1.54.0/lib -L native=/nix/store/yxgc37sx1a0fswq3hvvld54491ryx6sf-harfbuzz-10.0.1/lib -L native=/nix/store/qjfhf5gp6jwh6q0i00cggw0vghqdjww0-libseccomp-2.5.5-lib/lib -L native=/build/source/build/src/release/build/lcms2-sys-720705f2d0968c60/out -L native=/nix/store/jfyibphs7pv1izw879lrmr0pp1x3llb8-fontconfig-2.15.0-lib/lib -L native=/nix/store/waj425c88y21wccgk9zpyi3q48xq0sgk-freetype-2.13.3/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/jxhvcy7ckv5nzqqb1rxl72wv09dxa84x-gstreamer-1.24.7/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/jxhvcy7ckv5nzqqb1rxl72wv09dxa84x-gstreamer-1.24.7/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/jxhvcy7ckv5nzqqb1rxl72wv09dxa84x-gstreamer-1.24.7/lib -L native=/nix/store/i8r5f1y4kjbigmmlji2hyipm6f8gfaz1-gst-plugins-base-1.24.7/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/n09dlj6kskvjy08h8bhsd2vv2jp98b1i-graphene-1.10.8/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/dp2c6lh3mj8kx1l1520ackwjw8y9r400-gtk4-4.16.3/lib -L native=/nix/store/9l20xx4bw18qgkicjcrsfx7vfykp9m8h-cairo-1.18.2/lib -L native=/nix/store/alnzmaf07kv3dl4017vrzqngay5rx904-gdk-pixbuf-2.42.12/lib -L native=/nix/store/n09dlj6kskvjy08h8bhsd2vv2jp98b1i-graphene-1.10.8/lib -L native=/nix/store/vy93rplabj9l70a098rvp52ni9bg476v-pango-1.54.0/lib -L native=/nix/store/yxgc37sx1a0fswq3hvvld54491ryx6sf-harfbuzz-10.0.1/lib -L native=/nix/store/jwi3dpgv4xn6830q08vcdhph6h8n3zrr-vulkan-loader-1.3.296.0/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/dp2c6lh3mj8kx1l1520ackwjw8y9r400-gtk4-4.16.3/lib -L native=/nix/store/9l20xx4bw18qgkicjcrsfx7vfykp9m8h-cairo-1.18.2/lib -L native=/nix/store/alnzmaf07kv3dl4017vrzqngay5rx904-gdk-pixbuf-2.42.12/lib -L native=/nix/store/n09dlj6kskvjy08h8bhsd2vv2jp98b1i-graphene-1.10.8/lib -L native=/nix/store/vy93rplabj9l70a098rvp52ni9bg476v-pango-1.54.0/lib -L native=/nix/store/yxgc37sx1a0fswq3hvvld54491ryx6sf-harfbuzz-10.0.1/lib -L native=/nix/store/jwi3dpgv4xn6830q08vcdhph6h8n3zrr-vulkan-loader-1.3.296.0/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/jxhvcy7ckv5nzqqb1rxl72wv09dxa84x-gstreamer-1.24.7/lib -L native=/nix/store/i8r5f1y4kjbigmmlji2hyipm6f8gfaz1-gst-plugins-base-1.24.7/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/jxhvcy7ckv5nzqqb1rxl72wv09dxa84x-gstreamer-1.24.7/lib -L native=/nix/store/i8r5f1y4kjbigmmlji2hyipm6f8gfaz1-gst-plugins-base-1.24.7/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/jxhvcy7ckv5nzqqb1rxl72wv09dxa84x-gstreamer-1.24.7/lib -L native=/nix/store/i8r5f1y4kjbigmmlji2hyipm6f8gfaz1-gst-plugins-base-1.24.7/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/jxhvcy7ckv5nzqqb1rxl72wv09dxa84x-gstreamer-1.24.7/lib -L native=/nix/store/i8r5f1y4kjbigmmlji2hyipm6f8gfaz1-gst-plugins-base-1.24.7/lib -L native=/nix/store/6cxzs5y9jyii95kb3kdhczvszy9iv2dh-gst-plugins-bad-1.24.7/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/dp2c6lh3mj8kx1l1520ackwjw8y9r400-gtk4-4.16.3/lib -L native=/nix/store/9l20xx4bw18qgkicjcrsfx7vfykp9m8h-cairo-1.18.2/lib -L native=/nix/store/alnzmaf07kv3dl4017vrzqngay5rx904-gdk-pixbuf-2.42.12/lib -L native=/nix/store/n09dlj6kskvjy08h8bhsd2vv2jp98b1i-graphene-1.10.8/lib -L native=/nix/store/vy93rplabj9l70a098rvp52ni9bg476v-pango-1.54.0/lib -L native=/nix/store/yxgc37sx1a0fswq3hvvld54491ryx6sf-harfbuzz-10.0.1/lib -L native=/nix/store/jwi3dpgv4xn6830q08vcdhph6h8n3zrr-vulkan-loader-1.3.296.0/lib -L native=/nix/store/7kh8s4ddinzjcg763ri34cbi6fvj8qlg-libadwaita-1.6.2/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/dp2c6lh3mj8kx1l1520ackwjw8y9r400-gtk4-4.16.3/lib -L native=/nix/store/9l20xx4bw18qgkicjcrsfx7vfykp9m8h-cairo-1.18.2/lib -L native=/nix/store/alnzmaf07kv3dl4017vrzqngay5rx904-gdk-pixbuf-2.42.12/lib -L native=/nix/store/n09dlj6kskvjy08h8bhsd2vv2jp98b1i-graphene-1.10.8/lib -L native=/nix/store/vy93rplabj9l70a098rvp52ni9bg476v-pango-1.54.0/lib -L native=/nix/store/yxgc37sx1a0fswq3hvvld54491ryx6sf-harfbuzz-10.0.1/lib -L native=/nix/store/jwi3dpgv4xn6830q08vcdhph6h8n3zrr-vulkan-loader-1.3.296.0/lib -L native=/nix/store/dx52ppqp63ssz3ycjbgyb312nhj51bik-libshumate-1.3.0/lib -L native=/build/source/build/src/release/build/blake3-564488f0393aad6d/out -L native=/build/source/build/src/release/build/blake3-564488f0393aad6d/out -L native=/nix/store/bbd59cqw259149r2ddk4w1q0lr2fch8c-sqlite-3.46.1/lib -L native=/nix/store/k1dsk0zyq43pvi7f76is2rx6l4aphm5z-openssl-3.3.2/lib -L native=/nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib -L native=/nix/store/dp2c6lh3mj8kx1l1520ackwjw8y9r400-gtk4-4.16.3/lib -L native=/nix/store/9l20xx4bw18qgkicjcrsfx7vfykp9m8h-cairo-1.18.2/lib -L native=/nix/store/alnzmaf07kv3dl4017vrzqngay5rx904-gdk-pixbuf-2.42.12/lib -L native=/nix/store/n09dlj6kskvjy08h8bhsd2vv2jp98b1i-graphene-1.10.8/lib -L native=/nix/store/vy93rplabj9l70a098rvp52ni9bg476v-pango-1.54.0/lib -L native=/nix/store/yxgc37sx1a0fswq3hvvld54491ryx6sf-harfbuzz-10.0.1/lib -L native=/nix/store/jwi3dpgv4xn6830q08vcdhph6h8n3zrr-vulkan-loader-1.3.296.0/lib -L native=/nix/store/9zk4bf0h661w9vx2lw8m9lkshrvmxdsx-gtksourceview-5.14.2/lib -L native=/build/source/build/src/release/build/libwebp-sys-a6d50d5af2eab070/out -L native=/build/source/build/src/release/build/libwebp-sys-a6d50d5af2eab070/out` (signal: 9, SIGKILL: kill)
       > [45/46] Merging translations for data/org.gnome.Fractal.metainfo.xml
       > FAILED: src/fractal
       > /nix/store/b1wvkjx96i3s7wblz38ya0zr8i93zbc5-coreutils-9.5/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/9113334r56fmi13i8j6k8r2x92ml3c6b-cargo-1.82.0/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release && cp src/release/fractal src/fractal
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/swjdajv16x9bc63gdy9444zmrhk62awp-fractal-9.drv'.
error: 1 dependencies of derivation '/nix/store/3hi2hdiam7vw096qap6d9j0zxcgzjqy8-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vv0mia9b0i6dpdzb4264kaa8mgqn0v9w-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vjbnwfpsyyxmrqjhg9v82s3g0kwird5w-nixos-system-ThinkPadT470-24.11.20250105.cbd8ec4.drv' failed to build
```
```
$ sudo nix log /nix/store/swjdajv16x9bc63gdy9444zmrhk62awp-fractal-9.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/99y0xa39vhjqm62316vvvwv9nz0qb52d-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
/build/cargo-vendor-dir/glycin-2.0.1 /build/source
patching file src/sandbox.rs
Hunk #1 succeeded at 202 with fuzz 2 (offset 37 lines).
Hunk #2 succeeded at 299 (offset 66 lines).
/build/source
mesonConfigurePhase flags: --prefix=/nix/store/8xbpxvjdx2b3bvvj3l45r4lbrfp6pzq6-fractal-9 --libdir=/nix/store/8xbpxvjdx2b3bvvj3l45r4lbrfp6pzq6-fractal-9/lib --libexecdir=/nix/store/8xbpxvjdx2b3bvvj3l45r4lbrfp6pzq6-fractal->
The Meson build system
Version: 1.6.0
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: fractal
Project version: 9
Rust compiler for the host machine: rustc -C linker=gcc (rustc 1.82.0)
Rust linker for the host machine: rustc -C linker=gcc ld.bfd 2.43.1
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/16h31npnbgpkhxp1041dsifiklbw4mpr-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency glib-2.0 found: YES 2.82.1
Run-time dependency gio-2.0 found: YES 2.82.1
Run-time dependency gtk4 found: YES 4.16.3
Run-time dependency libadwaita-1 found: YES 1.6.2
Run-time dependency gstreamer-1.0 found: YES 1.24.7
Run-time dependency gstreamer-app-1.0 found: YES 1.24.7
Run-time dependency gstreamer-base-1.0 found: YES 1.24.7
Run-time dependency gstreamer-pbutils-1.0 found: YES 1.24.7
Run-time dependency gstreamer-play-1.0 found: YES 1.24.7
Run-time dependency gstreamer-video-1.0 found: YES 1.24.7
Run-time dependency gtksourceview-5 found: YES 5.14.2
Run-time dependency libwebp found: YES 1.4.0
Run-time dependency openssl found: YES 3.3.2
Run-time dependency shumate-1.0 found: YES 1.3.0
Run-time dependency sqlite3 found: YES 3.46.1
Run-time dependency libpipewire-0.3 found: YES 1.2.6
Run-time dependency xdg-desktop-portal found: YES 1.18.4
Program glib-compile-resources found: YES (/nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/glib-compile-resources)
Program glib-compile-schemas found: YES (/nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/glib-compile-schemas)
Program desktop-file-validate found: YES (/nix/store/knj1xryqb4mifsyj35xg299fyx49cb8i-desktop-file-utils-0.27/bin/desktop-file-validate)
Program appstreamcli found: NO
Program cargo found: YES (/nix/store/9113334r56fmi13i8j6k8r2x92ml3c6b-cargo-1.82.0/bin/cargo)
Message: cargo 1.82.0 (8f40fc59f 2024-08-21)
Message: rustc 1.82.0 (f6e511eec 2024-10-15) (built from a source tarball)
Configuring org.gnome.Fractal.desktop.in using configuration
Program msgfmt found: YES (/nix/store/v34vi1nqnkdbk8lydckhcn9zar100pmf-gettext-0.21.1/bin/msgfmt)
Configuring org.gnome.Fractal.metainfo.xml.in using configuration
Configuring org.gnome.Fractal.gschema.xml using configuration
Configuring org.gnome.Fractal.service using configuration
Dependency gio-2.0 found: YES 2.82.1 (cached)
Program /nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/glib-compile-resources found: YES (/nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/glib-compile-resources)
Program msginit found: YES (/nix/store/v34vi1nqnkdbk8lydckhcn9zar100pmf-gettext-0.21.1/bin/msginit)
Program msgmerge found: YES (/nix/store/v34vi1nqnkdbk8lydckhcn9zar100pmf-gettext-0.21.1/bin/msgmerge)
Program xgettext found: YES (/nix/store/v34vi1nqnkdbk8lydckhcn9zar100pmf-gettext-0.21.1/bin/xgettext)
Dependency gio-2.0 found: YES 2.82.1 (cached)
Program /nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/glib-compile-resources found: YES (/nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/glib-compile-resources)
Configuring config.rs using configuration
Message: Building in release mode
Dependency gio-2.0 found: YES 2.82.1 (cached)
Program /nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/glib-compile-schemas found: YES (/nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/glib-compile-schemas)
Program gtk4-update-icon-cache found: YES (/nix/store/dp2c6lh3mj8kx1l1520ackwjw8y9r400-gtk4-4.16.3/bin/gtk4-update-icon-cache)
Program update-desktop-database found: YES (/nix/store/knj1xryqb4mifsyj35xg299fyx49cb8i-desktop-file-utils-0.27/bin/update-desktop-database)
Build targets in project: 50

fractal 9

  User defined options
    auto_features: enabled
    bindir       : /nix/store/8xbpxvjdx2b3bvvj3l45r4lbrfp6pzq6-fractal-9/bin
    buildtype    : plain
    includedir   : /nix/store/8xbpxvjdx2b3bvvj3l45r4lbrfp6pzq6-fractal-9/include
    infodir      : /nix/store/8xbpxvjdx2b3bvvj3l45r4lbrfp6pzq6-fractal-9/share/info
    libdir       : /nix/store/8xbpxvjdx2b3bvvj3l45r4lbrfp6pzq6-fractal-9/lib
    libexecdir   : /nix/store/8xbpxvjdx2b3bvvj3l45r4lbrfp6pzq6-fractal-9/libexec
    localedir    : /nix/store/8xbpxvjdx2b3bvvj3l45r4lbrfp6pzq6-fractal-9/share/locale
    mandir       : /nix/store/8xbpxvjdx2b3bvvj3l45r4lbrfp6pzq6-fractal-9/share/man
    prefix       : /nix/store/8xbpxvjdx2b3bvvj3l45r4lbrfp6pzq6-fractal-9
    sbindir      : /nix/store/8xbpxvjdx2b3bvvj3l45r4lbrfp6pzq6-fractal-9/sbin
    wrap_mode    : nodownload

Found ninja-1.12.1 at /nix/store/s2lws03pga0vyq84kfa6h041n8csbg4p-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4
[1/46] Generating data/resources/resources_gresource with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
json-stripblanks preprocessing requested, but JSON_GLIB_FORMAT is not set, and json-glib-format is not in PATH
[2/46] Building translation po/ca/LC_MESSAGES/fractal-ca.mo
[3/46] Generating src/ui-resources_gresource with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[4/46] Building translation po/cs/LC_MESSAGES/fractal-cs.mo
[5/46] Building translation po/da/LC_MESSAGES/fractal-da.mo
[6/46] Building translation po/el/LC_MESSAGES/fractal-el.mo
[7/46] Building translation po/de/LC_MESSAGES/fractal-de.mo
[8/46] Building translation po/eo/LC_MESSAGES/fractal-eo.mo
[9/46] Building translation po/en_GB/LC_MESSAGES/fractal-en_GB.mo
[10/46] Building translation po/es/LC_MESSAGES/fractal-es.mo
[11/46] Building translation po/eu/LC_MESSAGES/fractal-eu.mo
[12/46] Building translation po/fa/LC_MESSAGES/fractal-fa.mo
[13/46] Building translation po/fi/LC_MESSAGES/fractal-fi.mo
[14/46] Building translation po/fur/LC_MESSAGES/fractal-fur.mo
[15/46] Building translation po/fy/LC_MESSAGES/fractal-fy.mo
[16/46] Building translation po/fr/LC_MESSAGES/fractal-fr.mo
[17/46] Building translation po/gl/LC_MESSAGES/fractal-gl.mo
[18/46] Building translation po/he/LC_MESSAGES/fractal-he.mo
[19/46] Building translation po/hi/LC_MESSAGES/fractal-hi.mo
[20/46] Building translation po/hr/LC_MESSAGES/fractal-hr.mo
[21/46] Building translation po/hu/LC_MESSAGES/fractal-hu.mo
[22/46] Building translation po/it/LC_MESSAGES/fractal-it.mo
[23/46] Building translation po/id/LC_MESSAGES/fractal-id.mo
[24/46] Building translation po/ja/LC_MESSAGES/fractal-ja.mo
[25/46] Building translation po/kk/LC_MESSAGES/fractal-kk.mo
[26/46] Building translation po/ka/LC_MESSAGES/fractal-ka.mo
[27/46] Building translation po/nb/LC_MESSAGES/fractal-nb.mo
[28/46] Building translation po/nl/LC_MESSAGES/fractal-nl.mo
[29/46] Building translation po/oc/LC_MESSAGES/fractal-oc.mo
[30/46] Building translation po/pl/LC_MESSAGES/fractal-pl.mo
[31/46] Building translation po/pt/LC_MESSAGES/fractal-pt.mo
[32/46] Building translation po/ro/LC_MESSAGES/fractal-ro.mo
[33/46] Building translation po/pt_BR/LC_MESSAGES/fractal-pt_BR.mo
[34/46] Building translation po/sk/LC_MESSAGES/fractal-sk.mo
[35/46] Building translation po/ru/LC_MESSAGES/fractal-ru.mo
[36/46] Building translation po/sr/LC_MESSAGES/fractal-sr.mo
[37/46] Building translation po/sr@latin/LC_MESSAGES/fractal-sr@latin.mo
[38/46] Building translation po/sl/LC_MESSAGES/fractal-sl.mo
[39/46] Building translation po/sv/LC_MESSAGES/fractal-sv.mo
[40/46] Building translation po/th/LC_MESSAGES/fractal-th.mo
[41/46] Building translation po/tr/LC_MESSAGES/fractal-tr.mo
[42/46] Building translation po/uk/LC_MESSAGES/fractal-uk.mo
[42/46] Generating src/cargo-build with a custom command
   Compiling proc-macro2 v1.0.87
   Compiling unicode-ident v1.0.13
   Compiling serde v1.0.210
   Compiling libc v0.2.159
   Compiling equivalent v1.0.1
   Compiling hashbrown v0.15.0
   Compiling winnow v0.6.20
   Compiling indexmap v2.6.0
   Compiling quote v1.0.37
   Compiling pkg-config v0.3.31
   Compiling syn v2.0.79
   Compiling target-lexicon v0.12.16
   Compiling heck v0.5.0
   Compiling smallvec v1.13.2
   Compiling version-compare v0.2.0
   Compiling autocfg v1.4.0
   Compiling cfg-if v1.0.0
   Compiling cfg-expr v0.17.0
   Compiling pin-project-lite v0.2.14
   Compiling memchr v2.7.4
   Compiling futures-core v0.3.31
   Compiling version_check v0.9.5
   Compiling once_cell v1.20.2
   Compiling futures-sink v0.3.31
   Compiling getrandom v0.2.15
   Compiling slab v0.4.9
   Compiling rand_core v0.6.4
   Compiling futures-channel v0.3.31
   Compiling futures-io v0.3.31
   Compiling shlex v1.3.0
   Compiling pin-utils v0.1.0
   Compiling futures-task v0.3.31
   Compiling jobserver v0.1.32
   Compiling bytes v1.7.2
   Compiling typenum v1.17.0
   Compiling cc v1.1.30
   Compiling thiserror v1.0.64
   Compiling generic-array v0.14.7
   Compiling log v0.4.22
   Compiling num-traits v0.2.19
   Compiling byteorder v1.5.0
   Compiling tracing-core v0.1.32
   Compiling crypto-common v0.1.6
   Compiling socket2 v0.5.7
   Compiling mio v1.0.2
   Compiling signal-hook-registry v1.4.2
   Compiling itoa v1.0.11
   Compiling crossbeam-utils v0.8.20
   Compiling siphasher v0.3.11
   Compiling percent-encoding v2.3.1
   Compiling subtle v2.6.1
   Compiling tinyvec_macros v0.1.1
   Compiling form_urlencoded v1.2.1
   Compiling tinyvec v1.8.0
   Compiling serde_derive v1.0.210
   Compiling zerocopy-derive v0.7.35
   Compiling futures-macro v0.3.31
   Compiling thiserror-impl v1.0.64
   Compiling zerocopy v0.7.35
   Compiling futures-util v0.3.31
   Compiling tokio-macros v2.4.0
   Compiling tracing-attributes v0.1.27
   Compiling tokio v1.40.0
   Compiling tracing v0.1.40
   Compiling futures-executor v0.3.31
   Compiling ppv-lite86 v0.2.20
   Compiling rand_chacha v0.3.1
   Compiling serde_spanned v0.6.8
   Compiling toml_datetime v0.6.8
   Compiling toml_edit v0.22.22
   Compiling bitflags v2.6.0
   Compiling either v1.13.0
   Compiling rand v0.8.5
   Compiling unicode-normalization v0.1.24
   Compiling semver v1.0.23
   Compiling paste v1.0.15
   Compiling toml v0.8.19
   Compiling system-deps v7.0.3
   Compiling proc-macro-crate v3.2.0
   Compiling block-buffer v0.10.4
   Compiling unicode-bidi v0.3.17
   Compiling cpufeatures v0.2.14
   Compiling digest v0.10.7
   Compiling idna v0.5.0
   Compiling glib-sys v0.20.4
   Compiling gobject-sys v0.20.4
   Compiling gio-sys v0.20.4
   Compiling glib-macros v0.20.4
   Compiling phf_shared v0.11.2
   Compiling fnv v1.0.7
   Compiling http v1.1.0
   Compiling phf_generator v0.11.2
   Compiling rustc_version v0.4.1
   Compiling url v2.5.2
   Compiling zeroize_derive v1.4.2
   Compiling glob v0.3.1
   Compiling zeroize v1.8.1
   Compiling ryu v1.0.18
   Compiling vcpkg v0.2.15
   Compiling phf_codegen v0.11.2
   Compiling gdk-pixbuf-sys v0.20.4
   Compiling pango-sys v0.20.4
   Compiling glib v0.20.4
   Compiling cairo-sys-rs v0.20.0
   Compiling unicase v2.7.0
   Compiling aho-corasick v1.1.3
   Compiling regex-syntax v0.8.5
   Compiling serde_json v1.0.128
   Compiling foldhash v0.1.3
   Compiling allocator-api2 v0.2.18
   Compiling gstreamer-sys v0.23.2
   Compiling regex-automata v0.4.8
   Compiling phf_shared v0.10.0
   Compiling lock_api v0.4.12
   Compiling parking_lot_core v0.9.10
   Compiling phf_generator v0.10.0
   Compiling regex v1.11.0
   Compiling gdk4-sys v0.9.2
   Compiling block-padding v0.3.3
   Compiling typewit_proc_macros v1.8.1
   Compiling scopeguard v1.2.0
   Compiling base64 v0.22.1
   Compiling anyhow v1.0.89
   Compiling new_debug_unreachable v1.0.6
   Compiling typewit v1.9.0
   Compiling inout v0.1.3
   Compiling string_cache_codegen v0.5.2
   Compiling clang-sys v1.8.1
   Compiling phf_macros v0.11.2
   Compiling gstreamer-base-sys v0.23.2
   Compiling graphene-sys v0.20.4
   Compiling num-integer v0.1.46
   Compiling memoffset v0.9.1
   Compiling powerfmt v0.2.0
   Compiling mac v0.1.1
   Compiling js_int v0.2.2
   Compiling futf v0.1.5
   Compiling deranged v0.3.11
   Compiling ruma-identifiers-validation v0.9.5 (https://github.com/ruma/ruma.git?rev=26165b23fc2ae9928c5497a21db3d31f4b44cc2a#26165b23)
   Compiling phf v0.11.2
   Compiling parking_lot v0.12.3
   Compiling markup5ever v0.14.0
   Compiling cipher v0.4.4
   Compiling konst_kernel v0.3.9
   Compiling gtk4-sys v0.9.2
   Compiling async-trait v0.1.83
   Compiling crossbeam-epoch v0.9.18
   Compiling num-conv v0.1.0
   Compiling utf-8 v0.7.6
   Compiling minimal-lexical v0.2.1
   Compiling precomputed-hash v0.1.1
   Compiling const_panic v0.2.10
   Compiling rayon-core v1.12.1
   Compiling time-core v0.1.2
   Compiling time v0.3.36
   Compiling konst v0.3.9
   Compiling nom v7.1.3
   Compiling string_cache v0.8.7
   Compiling ruma-macros v0.13.0 (https://github.com/ruma/ruma.git?rev=26165b23fc2ae9928c5497a21db3d31f4b44cc2a#26165b23)
   Compiling tendril v0.4.3
   Compiling crossbeam-deque v0.8.5
   Compiling serde_html_form v0.2.6
   Compiling openssl-sys v0.9.103
   Compiling gsk4-sys v0.9.2
   Compiling html5ever v0.29.0
   Compiling concurrent-queue v2.5.0
   Compiling libloading v0.8.5
   Compiling uuid v1.10.0
   Compiling cfg-expr v0.15.8
   Compiling as_variant v1.2.0
   Compiling wildmatch v2.4.0
   Compiling yansi-term v0.1.2
   Compiling parking v2.2.1
   Compiling unicode-width v0.1.14
   Compiling bytemuck v1.19.0
   Compiling gio v0.20.4
   Compiling web-time v1.1.0
   Compiling bindgen v0.69.5
   Compiling annotate-snippets v0.9.2
   Compiling event-listener v5.3.1
   Compiling system-deps v6.2.2
   Compiling cexpr v0.6.0
   Compiling num-bigint v0.4.6
   Compiling ruma-common v0.13.0 (https://github.com/ruma/ruma.git?rev=26165b23fc2ae9928c5497a21db3d31f4b44cc2a#26165b23)
   Compiling curve25519-dalek v4.1.3
   Compiling itertools v0.12.1
   Compiling proc-macro-error-attr2 v2.0.0
   Compiling lazy_static v1.5.0
   Compiling lazycell v1.3.0
   Compiling rustc-hash v1.1.0
   Compiling pulldown-cmark v0.12.1
   Compiling getopts v0.2.21
   Compiling proc-macro-error2 v2.0.1
   Compiling num-rational v0.4.2
   Compiling rayon v1.10.0
   Compiling event-listener-strategy v0.5.2
   Compiling hmac v0.12.1
   Compiling tokio-util v0.7.12
   Compiling arrayvec v0.7.6
   Compiling curve25519-dalek-derive v0.1.1
   Compiling universal-hash v0.5.1
   Compiling pulldown-cmark-escape v0.11.0
   Compiling rustversion v1.0.18
   Compiling byteorder-lite v0.1.0
   Compiling opaque-debug v0.3.1
   Compiling poly1305 v0.8.0
   Compiling image v0.25.2
   Compiling ruma-html v0.2.0 (https://github.com/ruma/ruma.git?rev=26165b23fc2ae9928c5497a21db3d31f4b44cc2a#26165b23)
   Compiling chacha20 v0.9.1
   Compiling http-body v1.0.1
   Compiling rmp v0.8.14
   Compiling sha2 v0.10.8
   Compiling itertools v0.13.0
   Compiling js_option v0.1.1
   Compiling aead v0.5.2
   Compiling zvariant_utils v2.1.0
   Compiling ahash v0.8.11
   Compiling httparse v1.9.5
   Compiling signature v2.2.0
   Compiling openssl v0.10.66
   Compiling foreign-types-shared v0.1.1
   Compiling foreign-types v0.3.2
   Compiling ed25519 v2.2.3
   Compiling chacha20poly1305 v0.10.1
   Compiling ruma-events v0.28.1 (https://github.com/ruma/ruma.git?rev=26165b23fc2ae9928c5497a21db3d31f4b44cc2a#26165b23)
   Compiling prost-derive v0.13.3
   Compiling rmp-serde v1.3.0
   Compiling libspa-sys v0.8.0
   Compiling matrix-pickle-derive v0.2.1
   Compiling pango v0.20.4
   Compiling gdk-pixbuf v0.20.4
   Compiling cairo-rs v0.20.1
   Compiling option-operations v0.5.0
   Compiling gstreamer-video-sys v0.23.2
   Compiling serde_bytes v0.11.15
   Compiling enumflags2_derive v0.7.10
   Compiling openssl-macros v0.1.1
   Compiling tower-service v0.3.3
   Compiling assign v1.1.1
   Compiling bitmaps v3.2.1
   Compiling muldiv v1.0.1
   Compiling try-lock v0.2.5
   Compiling cfg_aliases v0.2.1
   Compiling date_header v1.0.5
   Compiling maplit v1.0.2
   Compiling ruma-client-api v0.18.0 (https://github.com/ruma/ruma.git?rev=26165b23fc2ae9928c5497a21db3d31f4b44cc2a#26165b23)
   Compiling imbl-sized-chunks v0.1.2
   Compiling nix v0.29.0
   Compiling want v0.3.1
   Compiling gstreamer v0.23.2
   Compiling enumflags2 v0.7.10
   Compiling gdk4 v0.9.2
   Compiling matrix-pickle v0.2.1
   Compiling prost v0.13.3
   Compiling ed25519-dalek v2.1.1
   Compiling zvariant_derive v4.2.0
   Compiling x25519-dalek v2.0.1
   Compiling hkdf v0.12.4
   Compiling aes v0.8.4
   Compiling cbc v0.1.2
   Compiling libsqlite3-sys v0.28.0
   Compiling field-offset v0.3.6
   Compiling blake3 v1.5.4
   Compiling rand_xoshiro v0.6.0
   Compiling atomic_refcell v0.1.13
   Compiling native-tls v0.2.12
   Compiling rustix v0.38.37
   Compiling endi v1.1.0
   Compiling httpdate v1.0.3
   Compiling strsim v0.11.1
   Compiling matrix-sdk-common v0.7.0 (https://github.com/matrix-org/matrix-rust-sdk.git?rev=ee4ef2eb539f25d69ea3582a80646e467adceafd#ee4ef2eb)
   Compiling base64ct v1.6.0
   Compiling spin v0.9.8
   Compiling ident_case v1.0.1
   Compiling static_assertions v1.1.0
   Compiling zvariant v4.2.0
   Compiling darling_core v0.20.10
   Compiling vodozemac v0.8.1
   Compiling hyper v1.4.1
   Compiling imbl v3.0.0
   Compiling gstreamer-base v0.23.2
   Compiling hashbrown v0.14.5
   Compiling ruma v0.10.1 (https://github.com/ruma/ruma.git?rev=26165b23fc2ae9928c5497a21db3d31f4b44cc2a#26165b23)
   Compiling http-body-util v0.1.2
   Compiling qrcode v0.14.1
   Compiling tokio-stream v0.1.16
   Compiling pbkdf2 v0.12.2
   Compiling graphene-rs v0.20.4
   Compiling deadpool-runtime v0.1.4
   Compiling constant_time_eq v0.3.1
   Compiling openssl-probe v0.1.5
   Compiling adler2 v2.0.0
   Compiling linux-raw-sys v0.4.14
   Compiling mime v0.3.17
   Compiling readlock v0.1.8
   Compiling arrayref v0.3.9
   Compiling eyeball v0.8.8
   Compiling gsk4 v0.9.2
   Compiling miniz_oxide v0.8.0
   Compiling matrix-sdk-qrcode v0.7.1 (https://github.com/matrix-org/matrix-rust-sdk.git?rev=ee4ef2eb539f25d69ea3582a80646e467adceafd#ee4ef2eb)
   Compiling hashlink v0.9.1
   Compiling eyeball-im v0.5.0
   Compiling hyper-util v0.1.9
   Compiling darling_macro v0.20.10
   Compiling zbus_names v3.0.0
   Compiling zbus_macros v4.4.0
   Compiling async-broadcast v0.7.1
   Compiling ctr v0.9.2
   Compiling gstreamer-audio-sys v0.23.2
   Compiling gtk4-macros v0.9.1
   Compiling sha1 v0.10.6
   Compiling ulid v1.1.3
   Compiling pin-project-internal v1.1.6
   Compiling serde_repr v0.1.19
   Compiling sync_wrapper v1.0.1
   Compiling ordered-stream v0.2.0
   Compiling crc32fast v1.4.2
   Compiling num_cpus v1.16.0
   Compiling xdg-home v1.3.0
   Compiling dunce v1.0.5
   Compiling bs58 v0.5.1
   Compiling libseccomp-sys v0.2.1
   Compiling fallible-streaming-iterator v0.1.9
   Compiling xxhash-rust v0.8.12
   Compiling hex v0.4.3
   Compiling fallible-iterator v0.3.0
   Compiling iana-time-zone v0.1.61
   Compiling tower-layer v0.3.3
   Compiling chrono v0.4.38
   Compiling rusqlite v0.31.0
   Compiling zbus v4.4.0
   Compiling growable-bloom-filter v2.1.1
   Compiling matrix-sdk-crypto v0.7.2 (https://github.com/matrix-org/matrix-rust-sdk.git?rev=ee4ef2eb539f25d69ea3582a80646e467adceafd#ee4ef2eb)
   Compiling lcms2-sys v4.0.5
   Compiling deadpool v0.12.1
   Compiling flate2 v1.0.34
   Compiling pin-project v1.1.6
   Compiling gtk4 v0.9.2
   Compiling darling v0.20.10
   Compiling tokio-native-tls v0.3.1
   Compiling matrix-sdk-store-encryption v0.7.0 (https://github.com/matrix-org/matrix-rust-sdk.git?rev=ee4ef2eb539f25d69ea3582a80646e467adceafd#ee4ef2eb)
   Compiling deadpool-sync v0.1.4
   Compiling axum v0.7.5
   Compiling pipewire-sys v0.8.0
   Compiling libspa v0.8.0
   Compiling serde_urlencoded v0.7.1
   Compiling futures v0.3.31
   Compiling libseccomp v0.3.0
   Compiling include_dir_macros v0.7.4
   Compiling temp-dir v0.1.14
   Compiling libm v0.2.8
   Compiling rustls-pki-types v1.10.0
   Compiling unicode-segmentation v1.12.0
   Compiling convert_case v0.6.0
   Compiling rustls-pemfile v2.2.0
   Compiling gettext-sys v0.22.5
   Compiling include_dir v0.7.4
   Compiling cookie-factory v0.3.3
   Compiling matrix-sdk-base v0.7.0 (https://github.com/matrix-org/matrix-rust-sdk.git?rev=ee4ef2eb539f25d69ea3582a80646e467adceafd#ee4ef2eb)
   Compiling deadpool-sqlite v0.8.1
   Compiling hyper-tls v0.6.0
   Compiling derive_builder_core v0.20.2
   Compiling tower v0.4.13
   Compiling async-compression v0.4.15
   Compiling gst-plugin-version-helper v0.8.2
   Compiling axum-core v0.4.5
   Compiling gstreamer-video v0.23.2
   Compiling async-channel v2.3.1
   Compiling num-iter v0.1.45
   Compiling libwebp-sys v0.9.6
   Compiling gufo-common v0.1.3
   Compiling gstreamer-app-sys v0.23.2
   Compiling libshumate-sys v0.6.0
   Compiling gstreamer-play-sys v0.23.2
   Compiling libadwaita-sys v0.7.0
   Compiling sourceview5-sys v0.9.0
   Compiling gstreamer-pbutils-sys v0.23.2
   Compiling tokio-socks v0.5.2
   Compiling itertools v0.10.5
   Compiling nix v0.27.1
   Compiling serde_path_to_error v0.1.16
   Compiling foreign-types-macros v0.2.3
   Compiling async-stream-impl v0.3.6
   Compiling env_filter v0.1.2
   Compiling thread_local v1.1.8
   Compiling instant v0.1.13
   Compiling yeslogic-fontconfig-sys v6.0.0
   Compiling bitflags v1.3.2
   Compiling matrix-sdk v0.7.1 (https://github.com/matrix-org/matrix-rust-sdk.git?rev=ee4ef2eb539f25d69ea3582a80646e467adceafd#ee4ef2eb)
   Compiling humantime v2.1.0
   Compiling matchit v0.7.3
   Compiling ipnet v2.10.1
   Compiling foreign-types-shared v0.3.1
   Compiling num-bigint-dig v0.8.4
   Compiling fastrand v2.1.1
   Compiling g2poly v1.1.0
   Compiling regex-syntax v0.6.29
   Compiling g2gen v1.1.0
   Compiling tempfile v3.13.0
   Compiling reqwest v0.12.8
   Compiling regex-automata v0.1.10
   Compiling foreign-types v0.5.0
   Compiling env_logger v0.11.5
   Compiling dlib v0.5.2
   Compiling backoff v0.4.0
   Compiling async-stream v0.3.6
   Compiling aquamarine v0.6.0
   Compiling gst-plugin-gtk4 v0.13.1
   Compiling derive_builder_macro v0.20.2
   Compiling matrix-sdk-sqlite v0.7.1 (https://github.com/matrix-org/matrix-rust-sdk.git?rev=ee4ef2eb539f25d69ea3582a80646e467adceafd#ee4ef2eb)
   Compiling mime_guess v2.0.5
   Compiling tld v2.36.0
   Compiling num-complex v0.4.6
   Compiling memmap2 v0.9.5
   Compiling urlencoding v2.1.3
   Compiling overload v0.1.1
   Compiling bytesize v1.3.0
   Compiling mime2ext v0.1.53
   Compiling anymap2 v0.13.0
   Compiling g2p v1.1.0
   Compiling nu-ansi-term v0.46.0
   Compiling glycin-utils v2.0.0
   Compiling num v0.4.3
   Compiling pipewire v0.8.0
   Compiling derive_builder v0.20.2
   Compiling lcms2 v6.1.0
   Compiling matchers v0.1.0
   Compiling fuzzy-matcher v0.3.7
   Compiling gufo-exif v0.1.3
   Compiling gstreamer-audio v0.23.2
   Compiling eyeball-im-util v0.6.0
   Compiling memfd v0.6.4
   Compiling locale_config v0.3.0
   Compiling sharded-slab v0.1.7
   Compiling strum_macros v0.26.4
   Compiling lru v0.12.5
   Compiling tracing-log v0.2.0
   Compiling async-rx v0.1.3
   Compiling async-once-cell v0.5.4
   Compiling async_cell v0.2.2
   Compiling matrix-sdk-ui v0.7.0 (https://github.com/matrix-org/matrix-rust-sdk.git?rev=ee4ef2eb539f25d69ea3582a80646e467adceafd#ee4ef2eb)
   Compiling strum v0.26.3
   Compiling tracing-subscriber v0.3.18
   Compiling rqrr v0.8.0
   Compiling gstreamer-pbutils v0.23.2
   Compiling gettext-rs v0.7.2
   Compiling glycin v2.0.1
   Compiling sourceview5 v0.9.1
   Compiling libadwaita v0.7.0
   Compiling gstreamer-play v0.23.2
   Compiling libshumate v0.6.0
   Compiling gstreamer-app v0.23.2
   Compiling geo-uri v0.2.2
   Compiling ashpd v0.9.2
   Compiling oo7 v0.3.3
   Compiling webp v0.3.0
   Compiling secular v1.0.1
   Compiling linkify v0.10.0
   Compiling djb_hash v0.1.3
   Compiling fractal v9.0.0 (/build/source)
error: could not compile `fractal` (bin "fractal")

Caused by:
  process didn't exit successfully: `rustc --crate-name fractal --edition=2021 src/main.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type bin --emit=dep-info,link -C opt-level=3 >
[45/46] Merging translations for data/org.gnome.Fractal.metainfo.xml
FAILED: src/fractal
/nix/store/b1wvkjx96i3s7wblz38ya0zr8i93zbc5-coreutils-9.5/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/9113334r56fmi13i8j6k8r2x92ml3c6b-cargo-1.82.0/bin/cargo build --manifest-path /build/source/Cargo.toml >
ninja: build stopped: subcommand failed.

```
## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371718
