From: "Reza Rajan" <28660160+rezarajan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpu-screen-recorder: 5.4.0 -> 5.5.2
Date: Tue, 29 Apr 2025 17:23:54 +0000
Message-ID: <402864.patch.889cca9c29dc@nixpkgs.nixlore.dev>
In-Reply-To: <402864@nixpkgs.nixlore.dev>
References: <402864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402864/commits/889cca9c29dcf7838d3f14c8d7d7380789693900
X-GitHub-Login: rezarajan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/gpu-screen-recorder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/gpu-screen-recorder/default.nix b/pkgs/applications/video/gpu-screen-recorder/default.nix
index 5cd8d61a5a39..f1ade574018b 100644
--- a/pkgs/applications/video/gpu-screen-recorder/default.nix
+++ b/pkgs/applications/video/gpu-screen-recorder/default.nix
@@ -27,11 +27,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder";
-  version = "5.4.0";
+  version = "5.5.2";
 
   src = fetchurl {
     url = "https://dec05eba.com/snapshot/gpu-screen-recorder.git.${finalAttrs.version}.tar.gz";
-    hash = "sha256-E5wxWJVR1L5FEdq7WxhKHvQvg/zB8WIarFoogvqSaFE=";
+    hash = "sha256-u6QLenv3zzRp3e1yy2q1YI8ZB2BRzn1MwwBWYJxKfDY=";
   };
 
   sourceRoot = ".";
