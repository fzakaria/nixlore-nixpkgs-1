From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove inactive maintainer jfb
Date: Thu, 17 Apr 2025 10:12:15 +0000
Message-ID: <399431.patch.8dca18ba6874@nixpkgs.nixlore.dev>
In-Reply-To: <399431@nixpkgs.nixlore.dev>
References: <399431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399431/commits/8dca18ba68743b02aeb5ed7ab65a75ef2027dafc
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       | 6 ------
 pkgs/by-name/gx/gxmessage/package.nix | 2 +-
 pkgs/by-name/no/notion/package.nix    | 1 -
 3 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e6b577276734..c435ec719f75 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11223,12 +11223,6 @@
     githubId = 110620;
     name = "Jevin Maltais";
   };
-  jfb = {
-    email = "james@yamtime.com";
-    github = "tftio";
-    githubId = 143075;
-    name = "James Felix Black";
-  };
   jfchevrette = {
     email = "jfchevrette@gmail.com";
     github = "jfchevrette";
diff --git a/pkgs/by-name/gx/gxmessage/package.nix b/pkgs/by-name/gx/gxmessage/package.nix
index ff139bcee3b7..d859381ab9a3 100644
--- a/pkgs/by-name/gx/gxmessage/package.nix
+++ b/pkgs/by-name/gx/gxmessage/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     description = "GTK enabled dropin replacement for xmessage";
     homepage = "https://trmusson.dreamhosters.com/programs.html#gxmessage";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ jfb ];
+    maintainers = with lib.maintainers; [ ];
     platforms = with lib.platforms; linux;
     mainProgram = "gxmessage";
   };
diff --git a/pkgs/by-name/no/notion/package.nix b/pkgs/by-name/no/notion/package.nix
index ed09967977b0..73bbb9943e46 100644
--- a/pkgs/by-name/no/notion/package.nix
+++ b/pkgs/by-name/no/notion/package.nix
@@ -90,7 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21;
     mainProgram = "notion";
     maintainers = with lib.maintainers; [
-      jfb
       raboof
     ];
     platforms = lib.platforms.linux;
