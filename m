From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] maintainers: drop RGBCube
Date: Sun, 23 Feb 2025 00:49:07 +0000
Message-ID: <384382.patch.7dc635328006@nixpkgs.nixlore.dev>
In-Reply-To: <384382@nixpkgs.nixlore.dev>
References: <384382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384382/commits/7dc635328006b1ce4862997934da3fdadc206146
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Banned from the community on 2024-06-25.
---
 maintainers/maintainer-list.nix                | 7 -------
 pkgs/by-name/gr/gruvbox-plus-icons/package.nix | 2 +-
 pkgs/by-name/ma/material-cursors/package.nix   | 2 +-
 3 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 927fb0802df2..fe00f03a8a3a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19772,13 +19772,6 @@
     githubId = 44014925;
     name = "Rexx Larsson";
   };
-  RGBCube = {
-    name = "RGBCube";
-    email = "nixpkgs@rgbcu.be";
-    github = "RGBCube";
-    githubId = 78925721;
-    keys = [ { fingerprint = "jPaU3Vpm/GN0tUuDg72n2+bd9dDMWe4bnKM325eP7eI"; } ];
-  };
   rgnns = {
     email = "jglievano@gmail.com";
     github = "rgnns";
diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
index b182026972aa..ffb34bfd54bd 100644
--- a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
+++ b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
@@ -42,6 +42,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/SylEleuth/gruvbox-plus-icon-pack";
     license = licenses.gpl3Only;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ eureka-cpu RGBCube ];
+    maintainers = with maintainers; [ eureka-cpu ];
   };
 })
diff --git a/pkgs/by-name/ma/material-cursors/package.nix b/pkgs/by-name/ma/material-cursors/package.nix
index 76a4746e2e7f..a67071394999 100644
--- a/pkgs/by-name/ma/material-cursors/package.nix
+++ b/pkgs/by-name/ma/material-cursors/package.nix
@@ -38,6 +38,6 @@ stdenvNoCC.mkDerivation {
     homepage = "https://github.com/varlesh/material-cursors";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ RGBCube ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
