From: "James Cook" <falsifian@falsifian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove myself from maintainers.
Date: Mon, 02 Dec 2024 19:04:37 +0000
Message-ID: <361175.patch.476e0b59aa5f@nixpkgs.nixlore.dev>
In-Reply-To: <361175@nixpkgs.nixlore.dev>
References: <361175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361175/commits/476e0b59aa5f940dc3beb1d2b078d86194e129ec
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  | 6 ------
 pkgs/by-name/du/dump/package.nix | 2 +-
 pkgs/by-name/rf/rftg/package.nix | 2 +-
 3 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7602dd8ed69e..1ab17028a8a4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7062,12 +7062,6 @@
     githubId = 878822;
     name = "Tristan Helmich";
   };
-  falsifian = {
-    email = "james.cook@utoronto.ca";
-    github = "falsifian";
-    githubId = 225893;
-    name = "James Cook";
-  };
   fangpen = {
     email = "hello@fangpenlin.com";
     github = "fangpenlin";
diff --git a/pkgs/by-name/du/dump/package.nix b/pkgs/by-name/du/dump/package.nix
index f9e1b68ac395..856c2a3dfd15 100644
--- a/pkgs/by-name/du/dump/package.nix
+++ b/pkgs/by-name/du/dump/package.nix
@@ -20,6 +20,6 @@ stdenv.mkDerivation rec {
     homepage = "https://dump.sourceforge.io/";
     description = "Linux Ext2 filesystem dump/restore utilities";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ falsifian ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/rf/rftg/package.nix b/pkgs/by-name/rf/rftg/package.nix
index 70093d7589b1..8e30b7ff9a2e 100644
--- a/pkgs/by-name/rf/rftg/package.nix
+++ b/pkgs/by-name/rf/rftg/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     homepage = "http://keldon.net/rftg/";
     description = "Implementation of the card game Race for the Galaxy, including an AI";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.falsifian ];
+    maintainers = [ ];
   };
 
 }
