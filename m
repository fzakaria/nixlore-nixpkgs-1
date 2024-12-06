From: "Wim de With" <wf@dewith.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: 7.21.0 -> 7.22.0
Date: Fri, 06 Dec 2024 15:57:55 +0000
Message-ID: <362473.patch.39a2d79b95bb@nixpkgs.nixlore.dev>
In-Reply-To: <362473@nixpkgs.nixlore.dev>
References: <362473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362473/commits/39a2d79b95bbaed04c9c125051dab1a686540739
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kovidgoyal/calibre/releases/tag/v7.22.0
---
 pkgs/by-name/ca/calibre/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 09ca09b319ca..b2d155e0bc76 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -33,11 +33,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "calibre";
-  version = "7.21.0";
+  version = "7.22.0";
 
   src = fetchurl {
     url = "https://download.calibre-ebook.com/${finalAttrs.version}/calibre-${finalAttrs.version}.tar.xz";
-    hash = "sha256-61Nbclkt59sh8VHh3uRw0GvlDjlyOz1jrsFMMIuzPLE=";
+    hash = "sha256-RmCte6tok0F/ts5cacAFBksNYfnLylY4JCmTyb+6IUk=";
   };
 
   patches = [
@@ -115,6 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
         netifaces
         pillow
         pychm
+        pykakasi
         pyqt-builder
         pyqt6
         python
