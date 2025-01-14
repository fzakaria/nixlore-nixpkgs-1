From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_062/100]_gucharmap:_16.0.1_=E2=86=92_16.0.2?=
Date: Tue, 14 Jan 2025 05:37:44 +0000
Message-ID: <373641.patch.62fed29f1a74@nixpkgs.nixlore.dev>
In-Reply-To: <373641@nixpkgs.nixlore.dev>
References: <373641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373641/commits/62fed29f1a74be2a939822acaa28600491ab3562
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gucharmap/-/compare/16.0.1...16.0.2

* Upgraded docs to docbook 4.5.

(cherry picked from commit 2ed7474c5c8f38366aa105ed3f44ff6592e7a147)
---
 pkgs/by-name/gu/gucharmap/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gu/gucharmap/package.nix b/pkgs/by-name/gu/gucharmap/package.nix
index 38e2cd6f86b1..fc1db49d5c8c 100644
--- a/pkgs/by-name/gu/gucharmap/package.nix
+++ b/pkgs/by-name/gu/gucharmap/package.nix
@@ -18,7 +18,7 @@
   libxml2,
   yelp-tools,
   docbook_xsl,
-  docbook_xml_dtd_412,
+  docbook_xml_dtd_45,
   gsettings-desktop-schemas,
   unzip,
   unicode-character-database,
@@ -47,7 +47,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gucharmap";
-  version = "16.0.1";
+  version = "16.0.2";
 
   outputs = [
     "out"
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "GNOME";
     repo = "gucharmap";
     rev = finalAttrs.version;
-    hash = "sha256-eQ27TIggwQ2RjDQO5ytVrUT7iNtbP5HOwMcpzweMW8A=";
+    hash = "sha256-UaXgQIhAoI27iYWgZuZeO7Lv6J9pj06HPp0SZs/5abM=";
   };
 
   strictDeps = true;
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
       itstool
       gtk-doc
       docbook_xsl
-      docbook_xml_dtd_412
+      docbook_xml_dtd_45
       yelp-tools
       libxml2
       desktop-file-utils
