From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] signal-desktop: 7.56.1 -> 7.58.0
Date: Sun, 22 Jun 2025 15:16:20 +0000
Message-ID: <418529.c2994271232@nixpkgs.nixlore.dev>
In-Reply-To: <418529@nixpkgs.nixlore.dev>
References: <418529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418529#issuecomment-2994271232
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why didn't you wait for CI before merging here?

```
signal-webrtc> Running phase: configurePhase
signal-webrtc> gn flags: target_os=\"linux\" use_sysroot=false is_clang=false treat_warnings_as_errors=false rtc_build_examples=false rtc_build_tools=false rtc_use_x11=false rtc_enable_sctp=false rtc_libvpx_build_vp9=true rtc_disable_metrics=true rtc_disable_trace_events=true is_debug=false symbol_level=1 rtc_include_tests=false rtc_enable_protobuf=false rust_sysroot_absolute=\"/nix/store/9bc93rjal0wmb7cc5j0c94k5dfl2axiz-rustc-wrapper-1.86.0\"
signal-webrtc> ERROR at //build/toolchain/siso.gni:10:5: Unknown function.
signal-webrtc> if (path_exists("/usr/bin/gcert") ||  # linux
signal-webrtc>     ^----------
signal-webrtc> See //build/toolchain/rbe.gni:8:1: whence it was imported.
signal-webrtc> import("//build/toolchain/siso.gni")
signal-webrtc> ^----------------------------------
signal-webrtc> See //build/config/linux/pkg_config.gni:6:1: whence it was imported.
signal-webrtc> import("//build/toolchain/rbe.gni")
signal-webrtc> ^---------------------------------
signal-webrtc> See //BUILD.gn:24:1: whence it was imported.
signal-webrtc> import("//build/config/linux/pkg_config.gni")
signal-webrtc> ^-------------------------------------------
signal-webrtc> 
```
