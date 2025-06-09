From: "Savchenko Dmitriy" <apicalium@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pencil2d: added GStreamer dependency
Date: Mon, 09 Jun 2025 10:49:34 +0000
Message-ID: <415260.patch.fca24689a1fa@nixpkgs.nixlore.dev>
In-Reply-To: <415260@nixpkgs.nixlore.dev>
References: <415260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415260/commits/fca24689a1fa15d46ae39290ec5e7ec6c1cf2f95
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pencil2d/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pe/pencil2d/package.nix b/pkgs/by-name/pe/pencil2d/package.nix
index cb5b7b34374d..78cfcee4d186 100644
--- a/pkgs/by-name/pe/pencil2d/package.nix
+++ b/pkgs/by-name/pe/pencil2d/package.nix
@@ -5,6 +5,7 @@
   qt5,
   git,
   ffmpeg_6,
+  gst_all_1,
   nix-update-script,
 }:
 
@@ -54,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     qtsvg
     qtwayland
     ffmpeg_6
+    gst_all_1.gst-libav
   ];
 
   meta = {
