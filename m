From: "Reza Rajan" <28660160+rezarajan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpu-screen-recorder: 5.2.0 -> 5.4.0
Date: Tue, 29 Apr 2025 17:23:53 +0000
Message-ID: <402864.patch.6f75d7da458a@nixpkgs.nixlore.dev>
In-Reply-To: <402864@nixpkgs.nixlore.dev>
References: <402864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402864/commits/6f75d7da458ac18cd333252a5178e735a012dd1d
X-GitHub-Login: rezarajan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/gpu-screen-recorder/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/gpu-screen-recorder/default.nix b/pkgs/applications/video/gpu-screen-recorder/default.nix
index a508f27f8c48..5cd8d61a5a39 100644
--- a/pkgs/applications/video/gpu-screen-recorder/default.nix
+++ b/pkgs/applications/video/gpu-screen-recorder/default.nix
@@ -12,6 +12,7 @@
   dbus,
   ffmpeg,
   wayland,
+  wayland-scanner,
   vulkan-headers,
   pipewire,
   libdrm,
@@ -26,11 +27,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder";
-  version = "5.2.0";
+  version = "5.4.0";
 
   src = fetchurl {
     url = "https://dec05eba.com/snapshot/gpu-screen-recorder.git.${finalAttrs.version}.tar.gz";
-    hash = "sha256-7aUW0WhoTpkJhj9WjjI2lnq+vOCG53vl/4DckHmLPBo=";
+    hash = "sha256-E5wxWJVR1L5FEdq7WxhKHvQvg/zB8WIarFoogvqSaFE=";
   };
 
   sourceRoot = ".";
@@ -49,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg
     pipewire
     wayland
+    wayland-scanner
     vulkan-headers
     libdrm
     libva
