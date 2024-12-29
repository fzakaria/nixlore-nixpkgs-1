From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] legends-of-equestria: 2024.05.01 -> 2024.06.02
Date: Sun, 29 Dec 2024 23:48:29 +0000
Message-ID: <369260.patch.0784fb6fc717@nixpkgs.nixlore.dev>
In-Reply-To: <369260@nixpkgs.nixlore.dev>
References: <369260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369260/commits/0784fb6fc7170b53f658fb491f98c4b42b8c25bb
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/legends-of-equestria/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/le/legends-of-equestria/package.nix b/pkgs/by-name/le/legends-of-equestria/package.nix
index 32c87dd3cef9..1904a575cb86 100644
--- a/pkgs/by-name/le/legends-of-equestria/package.nix
+++ b/pkgs/by-name/le/legends-of-equestria/package.nix
@@ -29,7 +29,7 @@
 
 let
   pname = "legends-of-equestria";
-  version = "2024.05.01";
+  version = "2024.06.02";
   description = "Free-to-play MMORPG";
   runtimeDeps =
     [
@@ -73,9 +73,9 @@ stdenv.mkDerivation {
           megacmd
           unzip
         ];
-        url = "https://mega.nz/file/NjIwwJoK#MVi3C3FAcSQPd7FRpQc0CoStBG8jSFuPn0jD-pG3zY0";
+        url = "https://mega.nz/file/Z3oAGYDa#01EfQICR4k5BK56hWFckYKsfgdV36KoU91TvSBwKgxY";
         outputHashAlgo = "sha256";
-        outputHash = "VXBtEB3G5MTrWn9OOvmCG3sDoasjbKkLJruhdQZa4SQ=";
+        outputHash = "vpVIaRPrZih+ydWszsBF/JgO0AXh2rF/yOpBuI+V0m4=";
         outputHashMode = "recursive";
       }
       ''
@@ -102,7 +102,7 @@ stdenv.mkDerivation {
 
     loeHome=$out/lib/${pname}
     mkdir -p $loeHome
-    cp -r LoE/* $loeHome
+    cp -r Linux/* $loeHome
 
     makeWrapper $loeHome/LoE.x86_64 $out/bin/LoE \
       --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeDeps}"
