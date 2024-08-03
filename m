From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] boundary: nixfmt
Date: Sat, 03 Aug 2024 04:06:23 +0000
Message-ID: <331913.patch.9c116ffab332@nixpkgs.nixlore.dev>
In-Reply-To: <331913@nixpkgs.nixlore.dev>
References: <331913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331913/commits/9c116ffab332dcc1c7b6e1d5072816289f30f6b0
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/boundary/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/boundary/default.nix b/pkgs/tools/networking/boundary/default.nix
index 40f6f95b76ce..33a77d0b5788 100644
--- a/pkgs/tools/networking/boundary/default.nix
+++ b/pkgs/tools/networking/boundary/default.nix
@@ -1,4 +1,8 @@
-{ stdenv, lib, fetchzip }:
+{
+  stdenv,
+  lib,
+  fetchzip,
+}:
 
 stdenv.mkDerivation rec {
   pname = "boundary";
@@ -65,7 +69,10 @@ stdenv.mkDerivation rec {
     '';
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.bsl11;
-    maintainers = with maintainers; [ jk techknowlogick ];
+    maintainers = with maintainers; [
+      jk
+      techknowlogick
+    ];
     platforms = platforms.unix;
     mainProgram = "boundary";
   };
