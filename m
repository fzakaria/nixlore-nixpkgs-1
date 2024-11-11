From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironwail: 0.7.0 -> 0.8.0
Date: Mon, 11 Nov 2024 02:02:02 +0000
Message-ID: <355098.r2425975358@nixpkgs.nixlore.dev>
In-Reply-To: <355098@nixpkgs.nixlore.dev>
References: <355098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355098#pullrequestreview-2425975358
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
┌───────────────────>
│keenan in .cache/nixpkgs-review/pr-355098-1 via ❄️  impure (review-shell)
❄️ bsh ›
└─>./results/ironwail-x86_64-linux/bin/ironwail -basedir /home/keenan/Games/quake/quake-1
Command line: ./results/ironwail-x86_64-linux/bin/ironwail -basedir /home/keenan/Games/quake/quake-1
Found SDL version 2.30.6
Detected 32 CPUs.
Initializing Ironwail v0.8.0
Host_Init

Using add-on server "https://kexquake.s3.amazonaws.com"
Playing registered version.
Using renderer/network isolation.
Console initialized.
UDP Initialized
Server using protocol 999 (RMQ)
Exe: 18:11:02 Nov 10 2024 (Linux 64-bit)
384.0 megabyte heap

Video initialization
Could not set vsync interval to 1
Video mode: 2560 x 1440 24bit Z24 S8 360Hz
GL_VENDOR:   AMD
GL_RENDERER: AMD Radeon RX 7900 XTX (radeonsi, navi31, LLVM 18.1.8, DRM 3.59, 6.11.7)
GL_VERSION:  4.6 (Core Profile) Mesa 24.2.5
FOUND: EXT_texture_filter_anisotropic
FOUND: ARB_buffer_storage
FOUND: ARB_multi_bind
FOUND: ARB_bindless_texture
FOUND: ARB_shader_draw_parameters
FOUND: ARB_clip_control

Sound Initialization
SDL audio spec  : 44100 Hz, 1024 samples, 2 channels
SDL audio driver: pulseaudio - Browser, 65536 bytes buffer
Audio: 16 bit, stereo, 44100 Hz

Language initialization
ERROR: Couldn't read Steam manifest for app 2310.
Couldn't load 'localization/loc_english.txt'
ERROR: Couldn't read Steam manifest for app 2310.
Couldn't load 'localization/loc_english.txt'

========= Quake Initialized =========


Add-on server status:
 29 add-ons available for download
  0 add-ons already installed

execing quake.rc
execing default.cfg
execing ironwail.cfg
execing autoexec.cfg
3 demo(s) in loop
Playing demo from demo1.dem.

----------------------------------------

the Necropolis
Using protocol 15
Wrote ironwail.cfg.
Shutting down SDL sound
```

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
