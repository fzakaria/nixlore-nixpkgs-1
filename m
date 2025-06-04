From: "Sam Connelly" <myclevorname@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop clevor
Date: Wed, 04 Jun 2025 16:05:25 +0000
Message-ID: <413960.patch.37a85289a0fa@nixpkgs.nixlore.dev>
In-Reply-To: <413960@nixpkgs.nixlore.dev>
References: <413960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413960/commits/37a85289a0fa76d0783e849c09f33600d442cb2e
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                    | 6 ------
 pkgs/applications/science/math/cemu-ti/default.nix | 2 +-
 pkgs/by-name/co/convbin/package.nix                | 2 +-
 pkgs/by-name/co/convfont/package.nix               | 2 +-
 pkgs/by-name/co/convimg/package.nix                | 2 +-
 pkgs/by-name/fa/fasmg/package.nix                  | 5 +----
 pkgs/by-name/li/libticables2/package.nix           | 5 +----
 pkgs/by-name/li/libticalcs2/package.nix            | 5 +----
 pkgs/by-name/li/libticonv/package.nix              | 5 +----
 pkgs/by-name/li/libtifiles2/package.nix            | 5 +----
 pkgs/by-name/me/metadata/package.nix               | 2 +-
 pkgs/by-name/ti/tilem/package.nix                  | 5 +----
 12 files changed, 11 insertions(+), 35 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5314a22833d1..070342a3427d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4752,12 +4752,6 @@
     githubId = 848609;
     name = "Michael Bishop";
   };
-  clevor = {
-    email = "myclevorname@gmail.com";
-    github = "myclevorname";
-    githubId = 140354451;
-    name = "Samuel Connelly";
-  };
   clkamp = {
     email = "c@lkamp.de";
     github = "clkamp";
diff --git a/pkgs/applications/science/math/cemu-ti/default.nix b/pkgs/applications/science/math/cemu-ti/default.nix
index 8de76351a7e8..896cb8d9c84b 100644
--- a/pkgs/applications/science/math/cemu-ti/default.nix
+++ b/pkgs/applications/science/math/cemu-ti/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "CEmu";
     homepage = "https://ce-programming.github.io/CEmu";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ clevor ];
+    maintainers = with maintainers; [ ];
     platforms = [
       "x86_64-linux"
       "x86_64-darwin"
diff --git a/pkgs/by-name/co/convbin/package.nix b/pkgs/by-name/co/convbin/package.nix
index 512c0d6b889d..3812fbf4d810 100644
--- a/pkgs/by-name/co/convbin/package.nix
+++ b/pkgs/by-name/co/convbin/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://github.com/mateoconlechuga/convbin";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ clevor ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.all;
     mainProgram = "convbin";
   };
diff --git a/pkgs/by-name/co/convfont/package.nix b/pkgs/by-name/co/convfont/package.nix
index d740f068ea56..dd1423897667 100644
--- a/pkgs/by-name/co/convfont/package.nix
+++ b/pkgs/by-name/co/convfont/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
     description = "Converts font for use with FontLibC";
     homepage = "https://github.com/drdnar/convfont";
     license = lib.licenses.unfree;
-    maintainers = with maintainers; [ clevor ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.all;
     mainProgram = "convfont";
   };
diff --git a/pkgs/by-name/co/convimg/package.nix b/pkgs/by-name/co/convimg/package.nix
index 202cc987b1f4..1d9a3863dbc9 100644
--- a/pkgs/by-name/co/convimg/package.nix
+++ b/pkgs/by-name/co/convimg/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://github.com/mateoconlechuga/convimg";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ clevor ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.linux;
     mainProgram = "convimg";
   };
diff --git a/pkgs/by-name/fa/fasmg/package.nix b/pkgs/by-name/fa/fasmg/package.nix
index 66a20c9129e9..f12836e2f42f 100644
--- a/pkgs/by-name/fa/fasmg/package.nix
+++ b/pkgs/by-name/fa/fasmg/package.nix
@@ -90,10 +90,7 @@ stdenv.mkDerivation rec {
     mainProgram = "fasmg";
     homepage = "https://flatassembler.net";
     license = licenses.bsd3;
-    maintainers = with maintainers; [
-      orivej
-      clevor
-    ];
+    maintainers = with maintainers; [ orivej ];
     platforms = with platforms; intersectLists (linux ++ darwin) x86;
   };
 }
diff --git a/pkgs/by-name/li/libticables2/package.nix b/pkgs/by-name/li/libticables2/package.nix
index 162b8332c7f5..b2ed22b27cd2 100644
--- a/pkgs/by-name/li/libticables2/package.nix
+++ b/pkgs/by-name/li/libticables2/package.nix
@@ -69,10 +69,7 @@ stdenv.mkDerivation rec {
     description = "This library is part of the TiLP framework";
     homepage = "http://lpg.ticalc.org/prj_tilp/";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [
-      siraben
-      clevor
-    ];
+    maintainers = with maintainers; [ siraben ];
     platforms = with platforms; linux ++ darwin;
   };
 }
diff --git a/pkgs/by-name/li/libticalcs2/package.nix b/pkgs/by-name/li/libticalcs2/package.nix
index 4d488f260ef1..9cc1111328cc 100644
--- a/pkgs/by-name/li/libticalcs2/package.nix
+++ b/pkgs/by-name/li/libticalcs2/package.nix
@@ -44,10 +44,7 @@ stdenv.mkDerivation rec {
     description = "This library is part of the TiLP framework";
     homepage = "http://lpg.ticalc.org/prj_tilp/";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [
-      siraben
-      clevor
-    ];
+    maintainers = with maintainers; [ siraben ];
     platforms = with platforms; linux ++ darwin;
   };
 }
diff --git a/pkgs/by-name/li/libticonv/package.nix b/pkgs/by-name/li/libticonv/package.nix
index 5ef5348b7947..395f5e002023 100644
--- a/pkgs/by-name/li/libticonv/package.nix
+++ b/pkgs/by-name/li/libticonv/package.nix
@@ -33,10 +33,7 @@ stdenv.mkDerivation rec {
     description = "This library is part of the TiLP framework";
     homepage = "http://lpg.ticalc.org/prj_tilp/";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [
-      siraben
-      clevor
-    ];
+    maintainers = with maintainers; [ siraben ];
     platforms = with platforms; linux ++ darwin;
   };
 }
diff --git a/pkgs/by-name/li/libtifiles2/package.nix b/pkgs/by-name/li/libtifiles2/package.nix
index 6e2536604407..b5a1dbdb5ee5 100644
--- a/pkgs/by-name/li/libtifiles2/package.nix
+++ b/pkgs/by-name/li/libtifiles2/package.nix
@@ -33,10 +33,7 @@ stdenv.mkDerivation rec {
     description = "This library is part of the TiLP framework";
     homepage = "http://lpg.ticalc.org/prj_tilp/";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [
-      siraben
-      clevor
-    ];
+    maintainers = with maintainers; [ siraben ];
     platforms = with platforms; linux ++ darwin;
   };
 }
diff --git a/pkgs/by-name/me/metadata/package.nix b/pkgs/by-name/me/metadata/package.nix
index f9232b849ae1..df03dae973ef 100644
--- a/pkgs/by-name/me/metadata/package.nix
+++ b/pkgs/by-name/me/metadata/package.nix
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage {
 
   meta = {
     description = "Media metadata parser and formatter designed for human consumption, powered by FFmpeg";
-    maintainers = with lib.maintainers; [ clevor ];
+    maintainers = with lib.maintainers; [ ];
     license = lib.licenses.mit;
     homepage = "https://github.com/zmwangx/metadata";
     mainProgram = "metadata";
diff --git a/pkgs/by-name/ti/tilem/package.nix b/pkgs/by-name/ti/tilem/package.nix
index a5caea4922cc..9fee7818b287 100644
--- a/pkgs/by-name/ti/tilem/package.nix
+++ b/pkgs/by-name/ti/tilem/package.nix
@@ -33,10 +33,7 @@ stdenv.mkDerivation rec {
     homepage = "http://lpg.ticalc.org/prj_tilem/";
     description = "Emulator and debugger for Texas Instruments Z80-based graphing calculators";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
-      siraben
-      clevor
-    ];
+    maintainers = with maintainers; [ siraben ];
     platforms = platforms.linux ++ platforms.darwin;
     mainProgram = "tilem2";
   };
