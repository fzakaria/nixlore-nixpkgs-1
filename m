From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpu-screen-recorder-gtk: 5.0.0 -> 5.1.2
Date: Thu, 06 Feb 2025 00:45:05 +0000
Message-ID: <379722.patch.766ca46a6e23@nixpkgs.nixlore.dev>
In-Reply-To: <379722@nixpkgs.nixlore.dev>
References: <379722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379722/commits/766ca46a6e233573d13b977a96c7a2409e560567
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
index b399f39fefd8..d41989beba60 100644
--- a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
+++ b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
@@ -23,11 +23,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder-gtk";
-  version = "5.0.0";
+  version = "5.1.2";
 
   src = fetchurl {
     url = "https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.${finalAttrs.version}.tar.gz";
-    hash = "sha256-uXbiuA1XPWZVwQGLh47rKzCZSEUEPWqYALqMuCGA7do=";
+    hash = "sha256-bEcbri6+6/tQJmwWjrubVrEfD3rs4HSIa1etG8fiBBI=";
   };
 
   sourceRoot = ".";
