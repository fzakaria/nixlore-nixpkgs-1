From: "l1npengtul" <l1npengtul@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] remove .pkgs
Date: Tue, 07 Jan 2025 11:34:30 +0000
Message-ID: <371759.patch.4281a74038f0@nixpkgs.nixlore.dev>
In-Reply-To: <371759@nixpkgs.nixlore.dev>
References: <371759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371759/commits/4281a74038f0793fbd500d88ca42a5b612182332
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airwin2rack/package.nix | 31 +++++++++++++++++--------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index 1af7e3df0c40..24d6b84d9eda 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -30,6 +30,17 @@
   glib,
   gtk3-x11,
   curl,
+  vcv-rack,
+  jansson,
+  glew,
+  glfw,
+  libarchive,
+  speexdsp,
+  libpulseaudio,
+  libsamplerate,
+  rtmidi,
+  zstd,
+  jq,
   enableVCVRack ? false,
 }:
 let
@@ -117,16 +128,16 @@ stdenv.mkDerivation {
       sqlite
     ]
     ++ lib.optionals enableVCVRack [
-      pkgs.vcv-rack
-      pkgs.jansson
-      pkgs.glew
-      pkgs.glfw
-      pkgs.libarchive
-      pkgs.speexdsp
-      pkgs.libpulseaudio
-      pkgs.libsamplerate
-      pkgs.rtmidi
-      pkgs.zstd
+      vcv-rack
+      jansson
+      glew
+      glfw
+      libarchive
+      speexdsp
+      libpulseaudio
+      libsamplerate
+      rtmidi
+      zstd
     ];
 
   cmakeFlags =
