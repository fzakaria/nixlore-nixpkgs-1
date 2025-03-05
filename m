From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedbackd: 0.4.1 -> 0.7.0
Date: Wed, 05 Mar 2025 14:15:48 +0000
Message-ID: <385050.c2701072415@nixpkgs.nixlore.dev>
In-Reply-To: <385050@nixpkgs.nixlore.dev>
References: <385050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385050#issuecomment-2701072415
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure seems unrelated. cc @uninsane for adding `bwrap` code in https://github.com/NixOS/nixpkgs/pull/363157
```rust
error: builder for '/nix/store/y6x18gd4w56sg1wv3wiiiar4zchfwwjb-calls-47.0.drv' failed with exit code 1;
       last 25 log lines:
       > [451/472] Merging translations for plugins/provider/sip/sip.plugin
       > [452/472] Linking target plugins/provider/sip/libsip.so
       > [453/472] Linking target plugins/provider/tests/provider
       > [454/472] Linking target plugins/provider/tests/call
       > [455/472] Linking target plugins/provider/tests/origin
       > [456/472] Linking target plugins/provider/tests/media
       > [457/472] Linking target plugins/provider/tests/sip
       > [458/472] Linking target plugins/provider/tests/srtp
       > [459/472] Linking target tests/emergency-call-types
       > [460/472] Linking target plugins/provider/tests/sdp-crypto
       > [461/472] Linking target tests/util
       > [462/472] Linking target tests/services/calls-dbus-server
       > [463/472] Linking target tests/manager
       > [464/472] Linking target tests/plugins
       > [465/472] Linking target tests/settings
       > [466/472] Linking target tests/ui-call
       > [467/472] Linking target tests/ringer
       > [468/472] Linking target tests/dbus
       > [469/472] Linking target doc/libcalls-doc.so
       > [470/472] Linking target tests/contacts
       > [471/472] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
       > [472/472] Linking target tests/application
       > buildPhase completed in 3 minutes 22 seconds
       > Running phase: checkPhase
       > bwrap: setting up uid map: Permission denied
       For full logs, run:
         nix log /nix/store/y6x18gd4w56sg1wv3wiiiar4zchfwwjb-calls-47.0.drv
```
