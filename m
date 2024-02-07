From: "Mark Karpov" <markkarpov92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlc: use ffmpeg_4 in order to avoid segfaulting
Date: Wed, 07 Feb 2024 16:07:36 +0000
Message-ID: <287016.patch.eb5f90a6781c@nixpkgs.nixlore.dev>
In-Reply-To: <287016@nixpkgs.nixlore.dev>
References: <287016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287016/commits/eb5f90a6781c3c426fb79b5fc7991ce9ba528a42
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vlc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
index 2b5c86b0efb2..9e2e6b191403 100644
--- a/pkgs/applications/video/vlc/default.nix
+++ b/pkgs/applications/video/vlc/default.nix
@@ -11,7 +11,7 @@
 , avahi
 , dbus
 , faad2
-, ffmpeg
+, ffmpeg_4
 , flac
 , fluidsynth
 , freefont_ttf
@@ -136,7 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
     avahi
     dbus
     faad2
-    ffmpeg
+    ffmpeg_4
     flac
     fluidsynth
     fribidi
