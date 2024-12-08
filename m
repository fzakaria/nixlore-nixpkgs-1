From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: add aleksana to maintainer of various gtk packages
Date: Sun, 08 Dec 2024 12:40:50 +0000
Message-ID: <363198.patch.c140dc89ded7@nixpkgs.nixlore.dev>
In-Reply-To: <363198@nixpkgs.nixlore.dev>
References: <363198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363198/commits/c140dc89ded71300a775c2f35b07e45ce301b18f
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blanket/package.nix       | 5 ++++-
 pkgs/by-name/ea/easyeffects/package.nix   | 5 ++++-
 pkgs/by-name/fo/foliate/package.nix       | 5 ++++-
 pkgs/by-name/fr/fragments/package.nix     | 5 ++++-
 pkgs/by-name/qa/qalculate-gtk/package.nix | 7 ++++++-
 pkgs/by-name/tu/tuner/package.nix         | 5 ++++-
 pkgs/by-name/va/vaults/package.nix        | 5 ++++-
 pkgs/by-name/wa/warp/package.nix          | 6 +++++-
 8 files changed, 35 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bl/blanket/package.nix b/pkgs/by-name/bl/blanket/package.nix
index a89dfeec382f..775f5a831333 100644
--- a/pkgs/by-name/bl/blanket/package.nix
+++ b/pkgs/by-name/bl/blanket/package.nix
@@ -67,7 +67,10 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/rafaelmardojai/blanket";
     license = lib.licenses.gpl3Plus;
     mainProgram = "blanket";
-    maintainers = with lib.maintainers; [ onny ];
+    maintainers = with lib.maintainers; [
+      onny
+      aleksana
+    ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ea/easyeffects/package.nix b/pkgs/by-name/ea/easyeffects/package.nix
index bffd21b7f0c3..9ceefbbb98be 100644
--- a/pkgs/by-name/ea/easyeffects/package.nix
+++ b/pkgs/by-name/ea/easyeffects/package.nix
@@ -130,7 +130,10 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/wwmm/easyeffects";
     changelog = "https://github.com/wwmm/easyeffects/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ getchoo ];
+    maintainers = with lib.maintainers; [
+      getchoo
+      aleksana
+    ];
     mainProgram = "easyeffects";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/fo/foliate/package.nix b/pkgs/by-name/fo/foliate/package.nix
index 611006cc8299..956f576809a0 100644
--- a/pkgs/by-name/fo/foliate/package.nix
+++ b/pkgs/by-name/fo/foliate/package.nix
@@ -54,7 +54,10 @@ stdenv.mkDerivation rec {
     homepage = "https://johnfactotum.github.io/foliate";
     changelog = "https://github.com/johnfactotum/foliate/releases/tag/${version}";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ onny ];
+    maintainers = with maintainers; [
+      onny
+      aleksana
+    ];
     mainProgram = "foliate";
   };
 }
diff --git a/pkgs/by-name/fr/fragments/package.nix b/pkgs/by-name/fr/fragments/package.nix
index a3077697781d..bd6a65d673af 100644
--- a/pkgs/by-name/fr/fragments/package.nix
+++ b/pkgs/by-name/fr/fragments/package.nix
@@ -70,7 +70,10 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://gitlab.gnome.org/World/Fragments";
     description = "Easy to use BitTorrent client for the GNOME desktop environment";
-    maintainers = with maintainers; [ emilytrau ];
+    maintainers = with maintainers; [
+      emilytrau
+      aleksana
+    ];
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
     mainProgram = "fragments";
diff --git a/pkgs/by-name/qa/qalculate-gtk/package.nix b/pkgs/by-name/qa/qalculate-gtk/package.nix
index fad8dd6db35c..a4b148ad8da3 100644
--- a/pkgs/by-name/qa/qalculate-gtk/package.nix
+++ b/pkgs/by-name/qa/qalculate-gtk/package.nix
@@ -21,7 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     description = "Ultimate desktop calculator";
     homepage = "http://qalculate.github.io";
-    maintainers = with maintainers; [ gebner doronbehar alyaeanyx ];
+    maintainers = with maintainers; [
+      gebner
+      doronbehar
+      alyaeanyx
+      aleksana
+    ];
     license = licenses.gpl2Plus;
     mainProgram = "qalculate-gtk";
     platforms = platforms.all;
diff --git a/pkgs/by-name/tu/tuner/package.nix b/pkgs/by-name/tu/tuner/package.nix
index e4834143db8c..a241bcd408b5 100644
--- a/pkgs/by-name/tu/tuner/package.nix
+++ b/pkgs/by-name/tu/tuner/package.nix
@@ -63,6 +63,9 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
     mainProgram = "com.github.louis77.tuner";
-    maintainers = [ maintainers.abbe ];
+    maintainers = with maintainers; [
+      abbe
+      aleksana
+    ];
   };
 }
diff --git a/pkgs/by-name/va/vaults/package.nix b/pkgs/by-name/va/vaults/package.nix
index d2cb90dc51d8..64b2a1c1be6d 100644
--- a/pkgs/by-name/va/vaults/package.nix
+++ b/pkgs/by-name/va/vaults/package.nix
@@ -77,7 +77,10 @@ stdenv.mkDerivation rec {
     homepage = "https://mpobaschnig.github.io/vaults/";
     changelog = "https://github.com/mpobaschnig/vaults/releases/tag/${version}";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ benneti ];
+    maintainers = with lib.maintainers; [
+      benneti
+      aleksana
+    ];
     mainProgram = "vaults";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/wa/warp/package.nix b/pkgs/by-name/wa/warp/package.nix
index 964bc29202aa..ad80b7cf796b 100644
--- a/pkgs/by-name/wa/warp/package.nix
+++ b/pkgs/by-name/wa/warp/package.nix
@@ -71,7 +71,11 @@ stdenv.mkDerivation rec {
     description = "Fast and secure file transfer";
     homepage = "https://apps.gnome.org/Warp/";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ dotlambda foo-dogsquared ];
+    maintainers = with lib.maintainers; [
+      dotlambda
+      foo-dogsquared
+      aleksana
+    ];
     platforms = lib.platforms.all;
     mainProgram = "warp";
     broken = stdenv.hostPlatform.isDarwin;
