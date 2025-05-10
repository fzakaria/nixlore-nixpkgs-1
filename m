From: "FZDSLR" <FZDSLR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Sat, 10 May 2025 07:58:43 +0000
Message-ID: <402787.c2868616133@nixpkgs.nixlore.dev>
In-Reply-To: <402787@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#issuecomment-2868616133
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And it's the only user of v1 left in tree?

[gst_all_1.gst-plugins-bad](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/development/libraries/gstreamer/bad/default.nix) also use v1. But I haven't make sure whether it has a patch to use v2 or not.

```
git grep "webrtc-audio-processing_1"
pkgs/development/libraries/gstreamer/bad/default.nix:  webrtc-audio-processing_1,
pkgs/development/libraries/gstreamer/bad/default.nix:      webrtc-audio-processing_1
pkgs/servers/pulseaudio/default.nix:  webrtc-audio-processing_1,
pkgs/servers/pulseaudio/default.nix:        webrtc-audio-processing_1
```
