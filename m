From: "alienzj" <alienzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lan-mouse: install desktop and icon file
Date: Fri, 06 Jun 2025 02:33:15 +0000
Message-ID: <409262.rc2131374378@nixpkgs.nixlore.dev>
In-Reply-To: <409262.rc2127844797@nixpkgs.nixlore.dev>
References: <409262@nixpkgs.nixlore.dev> <409262.rc2127844797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409262#discussion_r2131374378
X-GitHub-Login: alienzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lan-mouse/package.nix b/pkgs/by-name/la/lan-mouse/package.nix
> @@ -45,11 +46,22 @@ rustPlatform.buildRustPackage rec {
>      libadwaita
>      libX11
>      libXtst
> +    librsvg

Tested, built successfully:
```
λ nix-build -A lan-mouse
this derivation will be built:
  /nix/store/iizs30c999d7rh6ffb60qwxisj1n9x9p-lan-mouse-0.10.0.drv
these 20 paths will be fetched (254.90 MiB download, 1629.90 MiB unpacked):
  /nix/store/r33qrcqw5ckdngikwbb3g4z5809mazqh-auditable-cargo-1.86.0
  /nix/store/npqlgsia03kfhv8m9mav6hfnbawpg0yg-cargo-1.86.0
  /nix/store/vdd44m188lf8qcrxqqblc7zgafm2ac7k-cargo-auditable-0.6.5
  /nix/store/npjxl62jz215lkmwv9x22ydgm82gfkny-cargo-build-hook.sh
  /nix/store/w422kcdkrfmzzi5qs0h81v36mri7z4cy-cargo-check-hook.sh
  /nix/store/s0k9h86j118dhmqmllagpfgajvr6s0j7-cargo-install-hook.sh
  /nix/store/7cayx6mq93wgigqg9khwzqpd20v39399-cargo-setup-hook.sh
  /nix/store/ygy471kcwmr7fx89pzclj9m1xlzrqqpa-die-hook
  /nix/store/lzlm2iks231kdicvhy4i356ai419ag87-graphene-1.10.8-dev
  /nix/store/3fqd3024jdy5xmgnzgw2phbnfffkmh48-gtk4-4.18.5-dev
  /nix/store/lbamywrpqg3746qgzdsiqplwf9xyqybv-lan-mouse-0.10.0-vendor
  /nix/store/9qnzfi8vwv7i3ksc8sx08l4hvskspff0-libadwaita-1.7.2-dev
  /nix/store/p6bg7qnyh6k15bn9nzzl1d83k6vjnygk-librsvg-2.60.0-dev
  /nix/store/pyvd4fcwfnwhdfs8w1f15ay4srnm3gh8-make-binary-wrapper-hook
  /nix/store/2mm3p5wcy1ifrcx5vp3bwsw7a76r77jc-rustc-1.86.0
  /nix/store/9bc93rjal0wmb7cc5j0c94k5dfl2axiz-rustc-wrapper-1.86.0
  /nix/store/hqdjwk6af2am3iwpqnn0s5lg7laq953j-source
  /nix/store/nivcx63drxqzm6pic6vm2wbkxl368w83-stdenv-linux
  /nix/store/qlf8zvsr9adwjqn1iv4x7a9fca0pdwl3-vulkan-loader-1.4.313.0-dev
  /nix/store/vbwwhwa83nv198p7qanmy21w7049h81b-wrap-gapps-hook
copying path '/nix/store/s0k9h86j118dhmqmllagpfgajvr6s0j7-cargo-install-hook.sh' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
copying path '/nix/store/lbamywrpqg3746qgzdsiqplwf9xyqybv-lan-mouse-0.10.0-vendor' from 'https://cache.nixos.org'...
copying path '/nix/store/hqdjwk6af2am3iwpqnn0s5lg7laq953j-source' from 'https://cache.nixos.org'...
copying path '/nix/store/vdd44m188lf8qcrxqqblc7zgafm2ac7k-cargo-auditable-0.6.5' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
copying path '/nix/store/npjxl62jz215lkmwv9x22ydgm82gfkny-cargo-build-hook.sh' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
copying path '/nix/store/w422kcdkrfmzzi5qs0h81v36mri7z4cy-cargo-check-hook.sh' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
copying path '/nix/store/7cayx6mq93wgigqg9khwzqpd20v39399-cargo-setup-hook.sh' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
copying path '/nix/store/ygy471kcwmr7fx89pzclj9m1xlzrqqpa-die-hook' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
copying path '/nix/store/nivcx63drxqzm6pic6vm2wbkxl368w83-stdenv-linux' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
copying path '/nix/store/lzlm2iks231kdicvhy4i356ai419ag87-graphene-1.10.8-dev' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
copying path '/nix/store/p6bg7qnyh6k15bn9nzzl1d83k6vjnygk-librsvg-2.60.0-dev' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
copying path '/nix/store/2mm3p5wcy1ifrcx5vp3bwsw7a76r77jc-rustc-1.86.0' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
copying path '/nix/store/qlf8zvsr9adwjqn1iv4x7a9fca0pdwl3-vulkan-loader-1.4.313.0-dev' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
copying path '/nix/store/pyvd4fcwfnwhdfs8w1f15ay4srnm3gh8-make-binary-wrapper-hook' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
copying path '/nix/store/3fqd3024jdy5xmgnzgw2phbnfffkmh48-gtk4-4.18.5-dev' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
copying path '/nix/store/9qnzfi8vwv7i3ksc8sx08l4hvskspff0-libadwaita-1.7.2-dev' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
copying path '/nix/store/vbwwhwa83nv198p7qanmy21w7049h81b-wrap-gapps-hook' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
copying path '/nix/store/9bc93rjal0wmb7cc5j0c94k5dfl2axiz-rustc-wrapper-1.86.0' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
copying path '/nix/store/npqlgsia03kfhv8m9mav6hfnbawpg0yg-cargo-1.86.0' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
copying path '/nix/store/r33qrcqw5ckdngikwbb3g4z5809mazqh-auditable-cargo-1.86.0' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
building '/nix/store/iizs30c999d7rh6ffb60qwxisj1n9x9p-lan-mouse-0.10.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/hqdjwk6af2am3iwpqnn0s5lg7laq953j-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/lan-mouse-0.10.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 12 --target x86_64-unknown-linux-gnu --offline --profile release
   Compiling proc-macro2 v1.0.89
   Compiling unicode-ident v1.0.13
   Compiling serde v1.0.214
   Compiling hashbrown v0.15.1
   Compiling equivalent v1.0.1
   Compiling winnow v0.6.20
   Compiling pkg-config v0.3.31
   Compiling heck v0.5.0
   Compiling target-lexicon v0.12.16
   Compiling smallvec v1.13.2
   Compiling version-compare v0.2.0
   Compiling libc v0.2.161
   Compiling autocfg v1.4.0
   Compiling pin-project-lite v0.2.15
   Compiling futures-core v0.3.31
   Compiling memchr v2.7.4
   Compiling bitflags v2.6.0
   Compiling futures-io v0.3.31
   Compiling futures-sink v0.3.31
   Compiling cfg-if v1.0.0
   Compiling futures-channel v0.3.31
   Compiling futures-task v0.3.31
   Compiling slab v0.4.9
   Compiling pin-utils v0.1.0
   Compiling stable_deref_trait v1.2.0
   Compiling rustix v0.38.39
   Compiling linux-raw-sys v0.4.14
   Compiling litemap v0.7.3
   Compiling writeable v0.5.5
   Compiling crossbeam-utils v0.8.20
   Compiling indexmap v2.6.0
   Compiling cfg-expr v0.17.0
   Compiling log v0.4.22
   Compiling quote v1.0.37
   Compiling bytes v1.8.0
   Compiling syn v2.0.87
   Compiling parking v2.2.1
   Compiling icu_locid_transform_data v1.5.0
   Compiling once_cell v1.20.2
   Compiling icu_properties_data v1.5.0
   Compiling concurrent-queue v2.5.0
   Compiling utf16_iter v1.0.5
   Compiling icu_normalizer_data v1.5.0
   Compiling utf8_iter v1.0.4
   Compiling write16 v1.0.0
   Compiling tracing-core v0.1.32
   Compiling memoffset v0.9.1
   Compiling static_assertions v1.1.0
   Compiling event-listener v5.3.1
   Compiling percent-encoding v2.3.1
   Compiling shlex v1.3.0
   Compiling cc v1.1.36
   Compiling form_urlencoded v1.2.1
   Compiling event-listener-strategy v0.5.2
   Compiling wayland-sys v0.31.5
   Compiling libloading v0.8.5
   Compiling byteorder v1.5.0
   Compiling thiserror v2.0.0
   Compiling gio v0.20.5
   Compiling fastrand v2.1.1
   Compiling signal-hook-registry v1.4.2
   Compiling mio v1.0.2
   Compiling socket2 v0.5.7
   Compiling semver v1.0.23
   Compiling getrandom v0.2.15
   Compiling dlib v0.5.2
   Compiling rand_core v0.6.4
   Compiling futures-lite v2.4.0
   Compiling async-lock v3.4.0
   Compiling quick-xml v0.36.2
   Compiling scoped-tls v1.0.1
   Compiling cfg_aliases v0.2.1
   Compiling downcast-rs v1.2.1
   Compiling endi v1.1.0
   Compiling wayland-client v0.31.7
   Compiling nix v0.29.0
   Compiling rustc_version v0.4.1
   Compiling async-channel v2.3.1
   Compiling field-offset v0.3.6
   Compiling utf8parse v0.2.2
   Compiling wayland-backend v0.3.7
   Compiling tinyvec_macros v0.1.1
   Compiling async-task v4.7.1
   Compiling serde_json v1.0.132
   Compiling tinyvec v1.8.0
   Compiling anstyle-parse v0.2.6
   Compiling xdg-home v1.3.0
   Compiling wayland-scanner v0.31.5
   Compiling async-broadcast v0.7.1
   Compiling aho-corasick v1.1.3
   Compiling x11 v2.21.0
   Compiling lock_api v0.4.12
   Compiling ordered-stream v0.2.0
   Compiling parking_lot_core v0.9.10
   Compiling is_terminal_polyfill v1.70.1
   Compiling colorchoice v1.0.3
   Compiling thiserror v1.0.68
   Compiling anstyle v1.0.10
   Compiling itoa v1.0.11
   Compiling regex-syntax v0.8.5
   Compiling hex v0.4.3
   Compiling ryu v1.0.18
   Compiling anstyle-query v1.1.2
   Compiling anstream v0.6.18
   Compiling unicode-normalization v0.1.24
   Compiling match_cfg v0.1.0
   Compiling unicode-bidi v0.3.17
   Compiling paste v1.0.15
   Compiling scopeguard v1.2.0
   Compiling hostname v0.3.1
   Compiling idna v0.4.0
   Compiling data-encoding v2.6.0
   Compiling clap_lex v0.7.2
   Compiling synstructure v0.13.1
   Compiling regex-automata v0.4.8
   Compiling strsim v0.11.1
   Compiling linked-hash-map v0.5.6
   Compiling ipnet v2.10.1
   Compiling quick-error v1.2.3
   Compiling lru-cache v0.1.2
   Compiling resolv-conf v0.7.0
   Compiling tempfile v3.13.0
   Compiling clap_builder v4.5.20
   Compiling parking_lot v0.12.3
   Compiling hostname v0.4.0
   Compiling memmap v0.7.0
   Compiling local-waker v0.1.4
   Compiling humantime v2.1.0
   Compiling local-channel v0.1.5
   Compiling serde_derive v1.0.214
   Compiling futures-macro v0.3.31
   Compiling zerofrom-derive v0.1.4
   Compiling yoke-derive v0.7.4
   Compiling zerovec-derive v0.10.3
   Compiling displaydoc v0.2.5
   Compiling tokio-macros v2.4.0
   Compiling futures-util v0.3.31
   Compiling icu_provider_macros v1.5.0
   Compiling tokio v1.41.0
   Compiling enumflags2_derive v0.7.10
   Compiling tracing-attributes v0.1.27
   Compiling zerocopy-derive v0.7.35
   Compiling zerofrom v0.1.4
   Compiling yoke v0.7.4
   Compiling zerovec v0.10.4
   Compiling thiserror-impl v2.0.0
   Compiling zerocopy v0.7.35
   Compiling tracing v0.1.40
   Compiling tinystr v0.7.6
   Compiling icu_collections v1.5.0
   Compiling ppv-lite86 v0.2.20
   Compiling icu_locid v1.5.0
   Compiling polling v3.7.3
   Compiling rand_chacha v0.3.1
   Compiling async-trait v0.1.83
   Compiling icu_provider v1.5.0
   Compiling async-io v2.3.4
   Compiling futures-executor v0.3.31
   Compiling icu_locid_transform v1.5.0
   Compiling futures v0.3.31
   Compiling async-signal v0.2.10
   Compiling rand v0.8.5
   Compiling wayland-protocols v0.32.5
   Compiling async-process v2.3.0
   Compiling serde_repr v0.1.19
   Compiling thiserror-impl v1.0.68
   Compiling icu_properties v1.5.1
   Compiling regex v1.11.1
   Compiling enum-as-inner v0.6.1
   Compiling clap_derive v4.5.18
   Compiling env_filter v0.1.2
   Compiling reis v0.4.0
   Compiling tokio-stream v0.1.16
   Compiling tokio-util v0.7.12
   Compiling env_logger v0.11.5
   Compiling serde_spanned v0.6.8
   Compiling toml_datetime v0.6.8
   Compiling zvariant_utils v3.0.2
   Compiling enumflags2 v0.7.10
   Compiling toml_edit v0.22.22
   Compiling icu_normalizer v1.5.0
   Compiling clap v4.5.20
   Compiling lan-mouse-ipc v0.2.0 (/build/source/lan-mouse-ipc)
   Compiling idna_adapter v1.2.0
   Compiling idna v1.0.3
   Compiling lan-mouse-cli v0.2.0 (/build/source/lan-mouse-cli)
   Compiling url v2.5.3
   Compiling toml v0.8.19
   Compiling proc-macro-crate v3.2.0
   Compiling system-deps v7.0.3
   Compiling hickory-proto v0.24.1
   Compiling glib-macros v0.20.5
   Compiling zvariant_derive v5.1.0
   Compiling num_enum_derive v0.7.3
   Compiling gtk4-macros v0.9.3
   Compiling wayland-protocols-wlr v0.3.5
   Compiling wayland-protocols-misc v0.3.5
   Compiling glib-sys v0.20.5
   Compiling gobject-sys v0.20.4
   Compiling gio-sys v0.20.5
   Compiling cairo-sys-rs v0.20.0
   Compiling gdk-pixbuf-sys v0.20.4
   Compiling pango-sys v0.20.4
   Compiling graphene-sys v0.20.4
   Compiling gdk4-sys v0.9.3
   Compiling gsk4-sys v0.9.3
   Compiling gtk4-sys v0.9.3
   Compiling zvariant v5.1.0
   Compiling num_enum v0.7.3
   Compiling libadwaita-sys v0.7.1
   Compiling input-event v0.3.0 (/build/source/input-event)
   Compiling hickory-resolver v0.24.1
   Compiling lan-mouse-proto v0.2.0 (/build/source/lan-mouse-proto)
   Compiling glib v0.20.5
   Compiling zbus_names v4.1.0
   Compiling zbus_macros v5.1.0
   Compiling zbus v5.1.0
   Compiling cairo-rs v0.20.5
   Compiling graphene-rs v0.20.4
   Compiling ashpd v0.10.2
   Compiling input-emulation v0.3.0 (/build/source/input-emulation)
   Compiling input-capture v0.3.0 (/build/source/input-capture)
warning: elided lifetime has a name
   --> input-capture/src/libei.rs:156:35
    |
154 | async fn create_session<'a>(
    |                         -- lifetime `'a` declared here
155 |     input_capture: &'a InputCapture<'a>,
156 | ) -> std::result::Result<(Session<'_, InputCapture<'_>>, BitFlags<Capabilities>), ashpd::Error> {
    |                                   ^^ this elided lifetime gets resolved as `'a`
    |
    = note: `#[warn(elided_named_lifetimes)]` on by default

warning: elided lifetime has a name
   --> input-capture/src/libei.rs:156:52
    |
154 | async fn create_session<'a>(
    |                         -- lifetime `'a` declared here
155 |     input_capture: &'a InputCapture<'a>,
156 | ) -> std::result::Result<(Session<'_, InputCapture<'_>>, BitFlags<Capabilities>), ashpd::Error> {
    |                                                    ^^ this elided lifetime gets resolved as `'a`

warning: `input-capture` (lib) generated 2 warnings
   Compiling glib-build-tools v0.20.0
   Compiling lan-mouse-gtk v0.2.0 (/build/source/lan-mouse-gtk)
   Compiling gdk-pixbuf v0.20.4
   Compiling pango v0.20.4
   Compiling gdk4 v0.9.3
   Compiling gsk4 v0.9.3
   Compiling gtk4 v0.9.3
   Compiling libadwaita v0.7.1
   Compiling lan-mouse v0.10.0 (/build/source)
    Finished `release` profile [optimized] target(s) in 4m 37s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 4 minutes 38 seconds
Running phase: checkPhase
Executing cargoCheckHook
cargoCheckHook flags: -j 12 --profile release --target x86_64-unknown-linux-gnu --offline --
warning: elided lifetime has a name
   --> input-capture/src/libei.rs:156:35
    |
154 | async fn create_session<'a>(
    |                         -- lifetime `'a` declared here
155 |     input_capture: &'a InputCapture<'a>,
156 | ) -> std::result::Result<(Session<'_, InputCapture<'_>>, BitFlags<Capabilities>), ashpd::Error> {
    |                                   ^^ this elided lifetime gets resolved as `'a`
    |
    = note: `#[warn(elided_named_lifetimes)]` on by default

warning: elided lifetime has a name
   --> input-capture/src/libei.rs:156:52
    |
154 | async fn create_session<'a>(
    |                         -- lifetime `'a` declared here
155 |     input_capture: &'a InputCapture<'a>,
156 | ) -> std::result::Result<(Session<'_, InputCapture<'_>>, BitFlags<Capabilities>), ashpd::Error> {
    |                                                    ^^ this elided lifetime gets resolved as `'a`

warning: `input-capture` (lib) generated 2 warnings
   Compiling lan-mouse v0.10.0 (/build/source)
    Finished `release` profile [optimized] target(s) in 20.93s
     Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/lan_mouse-cd2f66ba27c63460)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/lan_mouse-6d2106ef48febcd6)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests lan_mouse

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: fixupPhase
Wrapping program '/nix/store/w5vr3iw8h6hbl7yf8xph31kb0y7bmscs-lan-mouse-0.10.0/bin/lan-mouse'
shrinking RPATHs of ELF executables and libraries in /nix/store/w5vr3iw8h6hbl7yf8xph31kb0y7bmscs-lan-mouse-0.10.0
shrinking /nix/store/w5vr3iw8h6hbl7yf8xph31kb0y7bmscs-lan-mouse-0.10.0/bin/.lan-mouse-wrapped
shrinking /nix/store/w5vr3iw8h6hbl7yf8xph31kb0y7bmscs-lan-mouse-0.10.0/bin/lan-mouse
checking for references to /build/ in /nix/store/w5vr3iw8h6hbl7yf8xph31kb0y7bmscs-lan-mouse-0.10.0...
patching script interpreter paths in /nix/store/w5vr3iw8h6hbl7yf8xph31kb0y7bmscs-lan-mouse-0.10.0
stripping (with command strip and flags -S -p) in  /nix/store/w5vr3iw8h6hbl7yf8xph31kb0y7bmscs-lan-mouse-0.10.0/bin
/nix/store/w5vr3iw8h6hbl7yf8xph31kb0y7bmscs-lan-mouse-0.10.0

λ ll result
87894973 dr-xr-xr-x     - root root   1 Jan  1970   6 Jun 10:29  bin
87894976 dr-xr-xr-x     - root root   1 Jan  1970   6 Jun 10:29  share

λ ll result/bin
   inode Permissions Size User Group Date Modified Date Accessed Name
69668532 .r-xr-xr-x  11Mi root root   1 Jan  1970  20 May 14:55  .lan-mouse-wrapped
87894984 .r-xr-xr-x  16Ki root root   1 Jan  1970   6 Jun 10:29  lan-mouse

λ ll result/share
87894977 dr-xr-xr-x     - root root   1 Jan  1970   6 Jun 10:29  applications
87894979 dr-xr-xr-x     - root root   1 Jan  1970   6 Jun 10:29  icons

λ ll result/share/applications
87869497 .r--r--r--   306 root root   1 Jan  1970   6 Jun 10:23  de.feschber.LanMouse.desktop

λ ll result/share/icons
   inode Permissions Size User Group Date Modified Date Accessed Name
87894980 dr-xr-xr-x     - root root   1 Jan  1970   6 Jun 10:29  hicolor
```
