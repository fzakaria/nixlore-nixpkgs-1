From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: 1.40.0 -> 1.41.0
Date: Mon, 14 Jul 2025 09:19:28 +0000
Message-ID: <424187.c3068587589@nixpkgs.nixlore.dev>
In-Reply-To: <424187@nixpkgs.nixlore.dev>
References: <424187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424187#issuecomment-3068587589
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424187`
Commit: `30dc9dd02009abef786446d6e6ef560f7b965e11`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- cosmic-applets
- cosmic-applibrary
- cosmic-comp
- cosmic-comp.debug
- cosmic-files
- cosmic-greeter
- cosmic-launcher
- cosmic-notifications
- cosmic-session
- cosmic-store
- cosmic-term
- oboete
- onagre
- quick-webapps
- xdg-desktop-portal-cosmic
- xdg-desktop-portal-cosmic.debug

  :white_check_mark: 98 packages built:

- aba
- catppuccin-cursors
- catppuccin-cursors.frappeBlue
- catppuccin-cursors.frappeDark
- catppuccin-cursors.frappeFlamingo
- catppuccin-cursors.frappeGreen
- catppuccin-cursors.frappeLavender
- catppuccin-cursors.frappeLight
- catppuccin-cursors.frappeMaroon
- catppuccin-cursors.frappeMauve
- catppuccin-cursors.frappePeach
- catppuccin-cursors.frappePink
- catppuccin-cursors.frappeRed
- catppuccin-cursors.frappeRosewater
- catppuccin-cursors.frappeSapphire
- catppuccin-cursors.frappeSky
- catppuccin-cursors.frappeTeal
- catppuccin-cursors.frappeYellow
- catppuccin-cursors.latteBlue
- catppuccin-cursors.latteDark
- catppuccin-cursors.latteFlamingo
- catppuccin-cursors.latteGreen
- catppuccin-cursors.latteLavender
- catppuccin-cursors.latteLight
- catppuccin-cursors.latteMaroon
- catppuccin-cursors.latteMauve
- catppuccin-cursors.lattePeach
- catppuccin-cursors.lattePink
- catppuccin-cursors.latteRed
- catppuccin-cursors.latteRosewater
- catppuccin-cursors.latteSapphire
- catppuccin-cursors.latteSky
- catppuccin-cursors.latteTeal
- catppuccin-cursors.latteYellow
- catppuccin-cursors.macchiatoBlue
- catppuccin-cursors.macchiatoDark
- catppuccin-cursors.macchiatoFlamingo
- catppuccin-cursors.macchiatoGreen
- catppuccin-cursors.macchiatoLavender
- catppuccin-cursors.macchiatoLight
- catppuccin-cursors.macchiatoMaroon
- catppuccin-cursors.macchiatoMauve
- catppuccin-cursors.macchiatoPeach
- catppuccin-cursors.macchiatoPink
- catppuccin-cursors.macchiatoRed
- catppuccin-cursors.macchiatoRosewater
- catppuccin-cursors.macchiatoSapphire
- catppuccin-cursors.macchiatoSky
- catppuccin-cursors.macchiatoTeal
- catppuccin-cursors.macchiatoYellow
- catppuccin-cursors.mochaBlue
- catppuccin-cursors.mochaDark
- catppuccin-cursors.mochaFlamingo
- catppuccin-cursors.mochaGreen
- catppuccin-cursors.mochaLavender
- catppuccin-cursors.mochaLight
- catppuccin-cursors.mochaMaroon
- catppuccin-cursors.mochaMauve
- catppuccin-cursors.mochaPeach
- catppuccin-cursors.mochaPink
- catppuccin-cursors.mochaRed
- catppuccin-cursors.mochaRosewater
- catppuccin-cursors.mochaSapphire
- catppuccin-cursors.mochaSky
- catppuccin-cursors.mochaTeal
- catppuccin-cursors.mochaYellow
- catppuccin-sddm
- celeste
- cosmic-bg
- cosmic-design-demo
- cosmic-edit
- cosmic-ext-calculator
- cosmic-ext-tweaks
- cosmic-icons
- cosmic-idle
- cosmic-osd
- cosmic-panel
- cosmic-player
- cosmic-randr
- cosmic-screenshot
- cosmic-settings
- cosmic-workspaces-epoch
- cosmic-workspaces-epoch.debug
- dogdns
- dogdns.man
- examine
- find-billy
- forecast
- just
- just.doc
- just.man
- kabeljau
- libcosmicAppHook
- pop-launcher
- rofi-games
- ssh-openpgp-auth
- sshd-openpgp-auth
- tasks

---

Error logs: `x86_64-linux`

cosmic-applets
<pre>   Compiling wayland-protocols-wlr v0.3.6
   Compiling wayland-protocols-plasma v0.3.6
   Compiling icu_datetime v1.5.1
   Compiling icu_list v1.5.0
   Compiling document-features v0.2.11
   Compiling pin-project v1.1.10
   Compiling icu_segmenter v1.5.0
   Compiling drm-ffi v0.9.0
   Compiling icu_casemap v1.5.1
   Compiling xkb-data v0.2.1
   Compiling dbus-crossroads v0.5.2
   Compiling fast_image_resize v5.1.2
   Compiling dbus-tokio v0.7.6
   Compiling rand v0.9.0
   Compiling macaddr v1.0.1
   Compiling drm v0.14.1

thread 'main' panicked at cargo-auditable/src/cargo_auditable.rs:40:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>

cosmic-applibrary
<pre>    |        ^^^^^^^^^^

warning: constant `DRAG_THRESHOLD` is never used
  --> src/widgets/application.rs:33:7
   |
33 | const DRAG_THRESHOLD: f32 = 25.0;
   |       ^^^^^^^^^^^^^^

warning: field `path` is never read
  --> src/widgets/application.rs:37:5
   |
36 | pub struct ApplicationButton<'a, Message> {
   |            ----------------- field in this struct
37 |     path: PathBuf,
   |     ^^^^

thread 'main' panicked at cargo-auditable/src/cargo_auditable.rs:40:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>

cosmic-comp
<pre>   Compiling keyframe v1.1.1
   Compiling libsystemd v0.7.0
   Compiling iced_renderer v0.14.0-dev (https://github.com/pop-os/libcosmic/#8a0e74b1)
   Compiling rand v0.9.0
   Compiling iced_widget v0.14.0-dev (https://github.com/pop-os/libcosmic/#8a0e74b1)
   Compiling tracing-journald v0.3.1
   Compiling cosmic-protocols v0.1.0 (https://github.com/pop-os//cosmic-protocols?branch=main#bc4af918)
   Compiling log-panics v2.1.0
   Compiling reis v0.4.0
   Compiling sanitize-filename v0.5.0
   Compiling ordered-float v4.6.0
   Compiling sendfd v0.4.3
   Compiling clap_lex v0.7.4
   Compiling zbus v4.4.0
   Compiling iced v0.14.0-dev (https://github.com/pop-os/libcosmic/#8a0e74b1)
   Compiling libcosmic v0.1.0 (https://github.com/pop-os/libcosmic/#8a0e74b1)
error: could not compile `smithay` (lib)

Caused by:
  process didn't exit successfully: `rustc --crate-name smithay --edition=2021 /build/cosmic-comp-1.0.0-alpha.7-vendor/smithay-0.5.0/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -C linker-plugin-lto --cfg 'feature="aliasable"' --cfg 'feature="ash"' --cfg 'feature="backend_drm"' --cfg 'feature="backend_egl"' --cfg 'feature="backend_gbm"' --cfg 'feature="backend_libinput"' --cfg 'feature="backend_session"' --cfg 'feature="backend_session_libseat"' --cfg 'feature="backend_udev"' --cfg 'feature="backend_vulkan"' --cfg 'feature="backend_winit"' --cfg 'feature="backend_x11"' --cfg 'feature="cc"' --cfg 'feature="desktop"' --cfg 'feature="drm"' --cfg 'feature="drm-ffi"' --cfg 'feature="encoding_rs"' --cfg 'feature="gbm"' --cfg 'feature="gl_generator"' --cfg 'feature="glow"' --cfg 'feature="input"' --cfg 'feature="libloading"' --cfg 'feature="libseat"' --cfg 'feature="pixman"' --cfg 'feature="pkg-config"' --cfg 'feature="renderer_gl"' --cfg 'feature="renderer_glow"' --cfg 'feature="renderer_multi"' --cfg 'feature="renderer_pixman"' --cfg 'feature="scopeguard"' --cfg 'feature="tempfile"' --cfg 'feature="udev"' --cfg 'feature="wayland-client"' --cfg 'feature="wayland-cursor"' --cfg 'feature="wayland-egl"' --cfg 'feature="wayland-protocols"' --cfg 'feature="wayland-protocols-misc"' --cfg 'feature="wayland-protocols-wlr"' --cfg 'feature="wayland-server"' --cfg 'feature="wayland_frontend"' --cfg 'feature="winit"' --cfg 'feature="x11rb"' --cfg 'feature="x11rb_event_source"' --cfg 'feature="xwayland"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("aliasable", "ash", "backend_drm", "backend_egl", "backend_gbm", "backend_gbm_has_create_with_modifiers2", "backend_gbm_has_fd_for_plane", "backend_libinput", "backend_session", "backend_session_libseat", "backend_udev", "backend_vulkan", "backend_winit", "backend_x11", "cc", "default", "desktop", "drm", "drm-ffi", "encoding_rs", "gbm", "gl_generator", "glow", "input", "libloading", "libseat", "pixman", "pkg-config", "renderer_gl", "renderer_glow", "renderer_multi", "renderer_pixman", "renderer_test", "scopeguard", "tempfile", "test_all_features", "udev", "use_bindgen", "use_system_lib", "wayland-backend", "wayland-client", "wayland-cursor", "wayland-egl", "wayland-protocols", "wayland-protocols-misc", "wayland-protocols-wlr", "wayland-server", "wayland-sys", "wayland_frontend", "winit", "x11rb", "x11rb_event_source", "xwayland"))' -C metadata=82118e692e4e8a4e -C extra-filename=-433b1457f79f2eba --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/cc -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern aliasable=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libaliasable-50c84c5cecf3fac7.rmeta --extern appendlist=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libappendlist-bd223ec27b03c152.rmeta --extern ash=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libash-98274ec981d40017.rmeta --extern atomic_float=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libatomic_float-9b927a0533caca98.rmeta --extern bitflags=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libbitflags-b0dc9dc4c204eb99.rmeta --extern calloop=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcalloop-8161792171438568.rmeta --extern cgmath=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcgmath-f5644cebcc9c42de.rmeta --extern cursor_icon=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcursor_icon-94be153e46435360.rmeta --extern downcast_rs=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdowncast_rs-c2d112589b448c61.rmeta --extern drm=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdrm-b94ec3bd92fa7184.rmeta --extern drm_ffi=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdrm_ffi-045907c86f23fb00.rmeta --extern drm_fourcc=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdrm_fourcc-38bc7971f067ec38.rmeta --extern encoding_rs=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libencoding_rs-07436fc113113e4b.rmeta --extern errno=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liberrno-b65d77ab82689a50.rmeta --extern gbm=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libgbm-af6d0792ea2d3310.rmeta --extern glow=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libglow-8f1d12ed0495e019.rmeta --extern indexmap=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libindexmap-e63a3c84d3a6b3b0.rmeta --extern input=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libinput-6e1507c219197c66.rmeta --extern libc=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblibc-11fd80c3f9b5bd20.rmeta --extern libloading=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblibloading-f578962e65caf69c.rmeta --extern libseat=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblibseat-dc26d8c774bd84a5.rmeta --extern pixman=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpixman-e2251b95880d6ebd.rmeta --extern profiling=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libprofiling-5a2ff6ab3491927c.rmeta --extern rand=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librand-2e93544024db5357.rmeta --extern rustix=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librustix-0efd5493b25c2361.rmeta --extern scopeguard=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libscopeguard-585a1545a717538c.rmeta --extern smallvec=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsmallvec-9c890359a2fc25ea.rmeta --extern tempfile=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtempfile-fd91b8294b614233.rmeta --extern thiserror=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libthiserror-0ea78d7eb57feaff.rmeta --extern tracing=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtracing-5af9a138e5ccf1c6.rmeta --extern udev=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libudev-f13b844d065d522b.rmeta --extern wayland_client=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_client-0a99b2df71d7764e.rmeta --extern wayland_cursor=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_cursor-3391e237ef27b119.rmeta --extern wayland_egl=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_egl-ddc58e966d4da343.rmeta --extern wayland_protocols=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_protocols-55fa33f44df1b7f5.rmeta --extern wayland_protocols_misc=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_protocols_misc-6d320c6449c2fd49.rmeta --extern wayland_protocols_wlr=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_protocols_wlr-1c9390d19fbd5a8c.rmeta --extern wayland_server=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_server-1fc5ea0068f0dcf2.rmeta --extern winit=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwinit-c93e63a645f2f7b3.rmeta --extern x11rb=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libx11rb-c17fa1420edff9a9.rmeta --extern xkbcommon=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libxkbcommon-134a58caf01ca0b1.rmeta --cap-lints allow -Cforce-frame-pointers=yes -C link-arg=-Wl,--push-state,--no-as-needed -C link-arg=-lEGL -C link-arg=-lxkbcommon -C link-arg=-lX11 -C link-arg=-lX11-xcb -C link-arg=-lXcursor -C link-arg=-lXi -C link-arg=-lxcb -C link-arg=-lwayland-client -C link-arg=-lwayland-egl -C link-arg=-lvulkan -C link-arg=-Wl,--pop-state -L native=/nix/store/d6a8ckgb953nqr2qamidqzz1i7v473pm-mesa-libgbm-25.1.0/lib -L native=/nix/store/d6a8ckgb953nqr2qamidqzz1i7v473pm-mesa-libgbm-25.1.0/lib -L native=/nix/store/pb6fwczgq5d08yppb0mxsbvvzi2wl71g-systemd-minimal-libs-257.6/lib -L native=/nix/store/a0a7wdjhjv8205zk9ppjsznf3aafrk8s-seatd-0.9.1/lib -l gbm -l gbm --cfg 'feature="backend_gbm_has_fd_for_plane"' --cfg 'feature="backend_gbm_has_create_with_modifiers2"'` (signal: 9, SIGKILL: kill)</pre>

cosmic-files
<pre>   Compiling version-compare v0.2.0
   Compiling cpufeatures v0.2.17
   Compiling av1-grain v0.2.3
   Compiling parking_lot v0.12.3
   Compiling lyon_path v1.0.7
   Compiling serde_derive v1.0.219
   Compiling thiserror-impl v1.0.69
   Compiling displaydoc v0.2.5
   Compiling bytemuck_derive v1.9.3
   Compiling tracing-attributes v0.1.28
   Compiling zerofrom-derive v0.1.6
   Compiling yoke-derive v0.7.5
   Compiling zerovec-derive v0.10.3
   Compiling futures-macro v0.3.31
   Compiling icu_provider_macros v1.5.0
   Compiling profiling-procmacros v1.0.16

thread 'main' panicked at cargo-auditable/src/cargo_auditable.rs:40:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>

cosmic-greeter
<pre>   Compiling serde_repr v0.1.20
   Compiling tinystr v0.7.6
   Compiling icu_locid v1.5.0
   Compiling futures-executor v0.3.31
   Compiling enumflags2 v0.7.11
   Compiling icu_collections v1.5.0
   Compiling font-types v0.8.3
   Compiling futures v0.3.31
   Compiling zvariant v4.2.0
   Compiling tiny-skia-path v0.11.4
   Compiling regex-automata v0.4.9
   Compiling zune-jpeg v0.4.14
   Compiling icu_provider v1.5.0
   Compiling read-fonts v0.25.3
   Compiling image v0.25.5
   Compiling icu_locid_transform v1.5.0

thread 'main' panicked at cargo-auditable/src/cargo_auditable.rs:40:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>

cosmic-launcher
<pre>   Compiling tokio-stream v0.1.17
   Compiling icu_locid v1.5.0
   Compiling unicode-bidi-mirroring v0.2.0
   Compiling unic-langid v0.9.5
   Compiling read-fonts v0.25.3
   Compiling darling_macro v0.20.10
   Compiling form_urlencoded v1.2.1
   Compiling memoffset v0.9.1
   Compiling option-ext v0.2.0
   Compiling unicode-bidi v0.3.18
   Compiling bitflags v2.9.0
   Compiling enumflags2 v0.7.11
   Compiling icu_provider v1.5.0
   Compiling zvariant v3.15.2
   Compiling xkbcommon-dl v0.4.2
   Compiling rustybuzz v0.14.1

thread 'main' panicked at cargo-auditable/src/cargo_auditable.rs:40:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>

cosmic-notifications
<pre>   Compiling hashbrown v0.14.5
   Compiling proc-macro-error2 v2.0.1
   Compiling i18n-embed v0.15.3
   Compiling ron v0.8.1
   Compiling tracing-subscriber v0.3.19
   Compiling dashmap v6.1.0
   Compiling iced_renderer v0.14.0-dev (https://github.com/pop-os/libcosmic#91eae67d)
   Compiling iced_widget v0.14.0-dev (https://github.com/pop-os/libcosmic#91eae67d)
   Compiling locale_config v0.3.0
   Compiling xdg-shell-wrapper-config v0.1.0 (https://github.com/pop-os/cosmic-panel#23c3cdde)
   Compiling cosmic-notifications v0.1.0 (/build/source)
   Compiling termcolor v1.4.1
   Compiling fast_image_resize v5.1.2
   Compiling tracing-journald v0.3.1
   Compiling cosmic-panel-config v0.1.0 (https://github.com/pop-os/cosmic-panel#23c3cdde)
   Compiling i18n-embed-fl v0.9.3

thread 'main' panicked at cargo-auditable/src/cargo_auditable.rs:40:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>

cosmic-store
<pre>   Compiling unicode-ccc v0.2.0
   Compiling unicode-script v0.5.7
   Compiling png v0.17.16
   Compiling fontconfig-parser v0.5.7
   Compiling unicode-properties v0.1.3
   Compiling unicode-bidi-mirroring v0.2.0
   Compiling crypto-common v0.1.6
   Compiling block-buffer v0.10.4
   Compiling lyon_geom v1.0.6
   Compiling unicode-bidi v0.3.18
   Compiling base64 v0.22.1
   Compiling icu_locid_transform_data v1.5.1
   Compiling litemap v0.7.5
   Compiling writeable v0.5.5
   Compiling scopeguard v1.2.0
   Compiling lyon_path v1.0.7

thread 'main' panicked at cargo-auditable/src/cargo_auditable.rs:40:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>

cosmic-term
<pre>   Compiling scoped-tls v1.0.1
   Compiling slab v0.4.9
   Compiling num-traits v0.2.19
   Compiling dlib v0.5.2
   Compiling wayland-sys v0.31.6
   Compiling futures-core v0.3.31
   Compiling stable_deref_trait v1.2.0
   Compiling syn v2.0.100
   Compiling downcast-rs v1.2.1
   Compiling quick-xml v0.37.4
   Compiling equivalent v1.0.2
   Compiling wayland-client v0.31.8
   Compiling hashbrown v0.15.2
   Compiling jobserver v0.1.33
   Compiling futures-sink v0.3.31
   Compiling futures-io v0.3.31

thread 'main' panicked at cargo-auditable/src/cargo_auditable.rs:40:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>

oboete
<pre>   Compiling futures-io v0.3.31
   Compiling toml_datetime v0.6.11
   Compiling dlib v0.5.2
   Compiling wayland-sys v0.31.6
   Compiling arrayvec v0.7.6
   Compiling rustix v1.0.7
   Compiling hashbrown v0.15.4
   Compiling quote v1.0.40
   Compiling scoped-tls v1.0.1
   Compiling parking v2.2.1
   Compiling linux-raw-sys v0.9.4
   Compiling downcast-rs v1.2.1
   Compiling quick-xml v0.37.5
   Compiling wayland-client v0.31.10
   Compiling syn v2.0.104
   Compiling static_assertions v1.1.0

thread 'main' panicked at cargo-auditable/src/cargo_auditable.rs:40:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>

onagre
<pre>   Compiling iced_winit v0.12.2
   Compiling clap v4.5.23
   Compiling ico v0.3.0
   Compiling shell-words v1.1.0
   Compiling onagre-launcher-plugins v1.2.4
   Compiling onagre-launcher-toolkit v0.1.2
   Compiling glyphon v0.5.0
   Compiling iced_wgpu v0.12.1
   Compiling iced_renderer v0.12.1
   Compiling iced_widget v0.12.3
   Compiling iced v0.12.1
   Compiling onagre v1.1.1 (/build/source)

thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:109:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `onagre` (bin "onagre")

Caused by:
  process didn't exit successfully: `/nix/store/ipjksldzmw00pwndfc8v4wy99q83k8z2-cargo-auditable-0.6.5/bin/cargo-auditable rustc --crate-name onagre --edition=2018 src/main.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type bin --emit=dep-info,link -C opt-level=3 -C lto -C codegen-units=1 --cfg 'feature="default"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("debug", "default"))' -C metadata=794766b0ea2ff7f8 -C extra-filename=-ba504da166c0eb65 --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/cc -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern anyhow=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libanyhow-c363dee49003f4e6.rlib --extern clap=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libclap-0eaf1a8291d162e8.rlib --extern dirs=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdirs-948f6bfada6aa06f.rlib --extern freedesktop_icons=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libfreedesktop_icons-7b4e7fb7e2fb489d.rlib --extern iced=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libiced-b390d29180507f73.rlib --extern iced_core=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libiced_core-518bb2569b7182af.rlib --extern iced_runtime=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libiced_runtime-2696bcb6b320d96d.rlib --extern iced_style=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libiced_style-efcf410d673e0529.rlib --extern ico=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libico-7d5cff23b181d12b.rlib --extern onagre_launcher_toolkit=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libonagre_launcher_toolkit-e7f00de3112efafd.rlib --extern once_cell=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libonce_cell-26dfba9bd94f2d75.rlib --extern pest=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpest-65322373e4b0b9cb.rlib --extern pest_derive=/build/source/target/release/deps/libpest_derive-280ecc6f859b66d8.so --extern redb=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libredb-65e85b309ddee7c9.rlib --extern regex=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libregex-91d326ca96298c0d.rlib --extern serde=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde-4900b57269e372cc.rlib --extern serde_ini=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde_ini-c743337a86143964.rlib --extern serde_json=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde_json-709b04d75351c8b1.rlib --extern shell_words=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libshell_words-65dd3ae01de42e15.rlib --extern thiserror=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libthiserror-b2bdef58beff6ca2.rlib --extern tokio=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtokio-b6bfc6e97bb89c1e.rlib --extern tracing=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtracing-25675a340d17eca3.rlib --extern tracing_subscriber=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtracing_subscriber-0c6d95a92af0a5dd.rlib -Cforce-frame-pointers=yes -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/ring-6b53e00a23c515bf/out` (exit status: 101)</pre>

quick-webapps
<pre>   Compiling adler2 v2.0.0
   Compiling ordered-stream v0.2.0
   Compiling hex v0.4.3
   Compiling raw-window-handle v0.6.2
   Compiling miniz_oxide v0.8.5
   Compiling stable_deref_trait v1.2.0
   Compiling aho-corasick v1.1.3
   Compiling memoffset v0.7.1
   Compiling smithay-client-toolkit v0.19.2
   Compiling wayland-scanner v0.31.6
   Compiling crc32fast v1.4.2
   Compiling cursor-icon v1.1.0
   Compiling xcursor v0.3.8
   Compiling regex-syntax v0.8.5
   Compiling mio v1.0.3
   Compiling signal-hook-registry v1.4.2

thread 'main' panicked at cargo-auditable/src/cargo_auditable.rs:40:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>

xdg-desktop-portal-cosmic
<pre>   Compiling same-file v1.0.6
   Compiling imgref v1.11.0
   Compiling walkdir v2.5.0
   Compiling gif v0.13.1
   Compiling lyon_path v1.0.7
   Compiling serde_derive v1.0.219
   Compiling thiserror-impl v1.0.69
   Compiling bytemuck_derive v1.9.2
   Compiling displaydoc v0.2.5
   Compiling tracing-attributes v0.1.28
   Compiling zerofrom-derive v0.1.6
   Compiling yoke-derive v0.7.5
   Compiling zerovec-derive v0.10.3
   Compiling futures-macro v0.3.31
   Compiling phf_macros v0.11.3
   Compiling tokio-macros v2.5.0

thread 'main' panicked at cargo-auditable/src/cargo_auditable.rs:40:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>
