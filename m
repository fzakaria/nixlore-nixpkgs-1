From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tauon: sort arguments by usage order
Date: Wed, 21 Aug 2024 19:40:47 +0000
Message-ID: <336391.patch.f66ce6a56f28@nixpkgs.nixlore.dev>
In-Reply-To: <336391@nixpkgs.nixlore.dev>
References: <336391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336391/commits/f66ce6a56f28f62623fd02f1ce94335892bd4a27
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/tauon/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/audio/tauon/default.nix b/pkgs/applications/audio/tauon/default.nix
index 660348fcf84d..b134aa4b43d1 100644
--- a/pkgs/applications/audio/tauon/default.nix
+++ b/pkgs/applications/audio/tauon/default.nix
@@ -2,25 +2,25 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  kissfft,
+  miniaudio,
   pkg-config,
   python3Packages,
-  ffmpeg,
+  gobject-introspection,
   flac,
-  librsvg,
   game-music-emu,
-  gobject-introspection,
   gtk3,
-  kissfft,
   libappindicator,
   libnotify,
+  libopenmpt,
+  librsvg,
   libsamplerate,
   libvorbis,
-  miniaudio,
   mpg123,
-  libopenmpt,
   opusfile,
-  wavpack,
   pango,
+  wavpack,
+  ffmpeg,
   pulseaudio,
   withDiscordRPC ? false,
 }:
