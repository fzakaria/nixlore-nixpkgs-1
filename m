From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: sanana -> lzcunt, update details
Date: Wed, 26 Feb 2025 18:40:33 +0000
Message-ID: <385342.patch.91042af346b7@nixpkgs.nixlore.dev>
In-Reply-To: <385342@nixpkgs.nixlore.dev>
References: <385342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385342/commits/91042af346b7d08d4c02b27da4a77c5ce954ef7a
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       | 15 ++++++++-------
 pkgs/by-name/fr/freesweep/package.nix |  2 +-
 pkgs/by-name/li/limine/package.nix    |  2 +-
 3 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ff7b3d8b9beb..e54af0cf483a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14000,6 +14000,14 @@
     githubId = 39707188;
     name = "Lynn Dong";
   };
+  lzcunt = {
+    email = "umutinanerdogan@proton.me";
+    github = "lzcunt";
+    githubId = 40492846;
+    keys = [ { fingerprint = "B766 7717 1644 5ABC DE82  94AA 4679 BF7D CC04 4783"; } ];
+    matrix = "@sananatheskenana:matrix.org";
+    name = "sanana the skenana";
+  };
   m00wl = {
     name = "Moritz Lumme";
     email = "moritz.lumme@gmail.com";
@@ -20781,13 +20789,6 @@
     githubId = 34161949;
     keys = [ { fingerprint = "155C F413 0129 C058 9A5F  5524 3658 73F2 F0C6 153B"; } ];
   };
-  sanana = {
-    email = "asya@waifu.club";
-    github = "lunabunja";
-    githubId = 40492846;
-    keys = [ { fingerprint = "B766 7717 1644 5ABC DE82  94AA 4679 BF7D CC04 4783"; } ];
-    name = "sanana the skenana";
-  };
   sander = {
     email = "s.vanderburg@tudelft.nl";
     github = "svanderburg";
diff --git a/pkgs/by-name/fr/freesweep/package.nix b/pkgs/by-name/fr/freesweep/package.nix
index 712bede171b2..577d4a71e86c 100644
--- a/pkgs/by-name/fr/freesweep/package.nix
+++ b/pkgs/by-name/fr/freesweep/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation {
     mainProgram = "freesweep";
     homepage = "https://github.com/rwestlund/freesweep";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ sanana ];
+    maintainers = with lib.maintainers; [ lzcunt ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 1b94f1f8ae23..4690a21493ee 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -109,8 +109,8 @@ stdenv.mkDerivation {
       licenses.zlib # tinf
     ];
     maintainers = [
+      maintainers.lzcunt
       maintainers.phip1611
-      maintainers.sanana
       maintainers.surfaceflinger
     ];
   };
