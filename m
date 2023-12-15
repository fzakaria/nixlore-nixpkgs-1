From: "Stephen Andary" <stephen@jamminmusic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] undo formatting changes
Date: Fri, 15 Dec 2023 14:44:54 +0000
Message-ID: <274476.patch.3b7b9aa4f203@nixpkgs.nixlore.dev>
In-Reply-To: <274476@nixpkgs.nixlore.dev>
References: <274476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274476/commits/3b7b9aa4f203128cd45d8e2a7e7420cde6fe0faf
X-GitHub-Login: andar1an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/etcher/default.nix | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/misc/etcher/default.nix b/pkgs/tools/misc/etcher/default.nix
index 1e0cb418e766..e95d08163590 100644
--- a/pkgs/tools/misc/etcher/default.nix
+++ b/pkgs/tools/misc/etcher/default.nix
@@ -1,15 +1,15 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  bash,
-  util-linux,
-  autoPatchelfHook,
-  dpkg,
-  makeWrapper,
-  udev,
-  electron_25,
+{ lib
+, stdenv
+, fetchurl
+, bash
+, util-linux
+, autoPatchelfHook
+, dpkg
+, makeWrapper
+, udev
+, electron_25
 }:
+
 stdenv.mkDerivation rec {
   pname = "etcher";
   version = "1.18.13"; # 1.18.13 uses electron 25
@@ -65,8 +65,8 @@ stdenv.mkDerivation rec {
     homepage = "https://etcher.io/";
     license = licenses.asl20;
     mainProgram = pname;
-    maintainers = with maintainers; [wegank];
-    platforms = ["x86_64-linux"];
-    sourceProvenance = with sourceTypes; [binaryNativeCode];
+    maintainers = with maintainers; [ wegank ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
 }
