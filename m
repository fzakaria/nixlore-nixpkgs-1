From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] libadwaita: 1.7.2 -> 1.7.3
Date: Fri, 20 Jun 2025 07:41:24 +0000
Message-ID: <418358.patch.d1da8db85ccf@nixpkgs.nixlore.dev>
In-Reply-To: <418358@nixpkgs.nixlore.dev>
References: <418358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418358/commits/d1da8db85ccf3cd117a4af2b6c6cca4d6d6c611a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/GNOME/libadwaita/-/compare/refs/tags/1.7.2...1.7.3

Changelog: https://gitlab.gnome.org/GNOME/libadwaita/-/blob/1.7.3/NEWS
(cherry picked from commit a839a9dc552cc7ab72851adc4598278efabc8e39)
---
 pkgs/by-name/li/libadwaita/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libadwaita/package.nix b/pkgs/by-name/li/libadwaita/package.nix
index 3a224ecaa0e1..af8f38b0aabd 100644
--- a/pkgs/by-name/li/libadwaita/package.nix
+++ b/pkgs/by-name/li/libadwaita/package.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libadwaita";
-  version = "1.7.2";
+  version = "1.7.3";
 
   outputs = [
     "out"
@@ -36,8 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "libadwaita";
-    rev = finalAttrs.version;
-    hash = "sha256-3QrFoUaQe2uIUTV/D4Da31o9Ee2d39/9mz1Is1/x3As=";
+    tag = finalAttrs.version;
+    hash = "sha256-zVmVh1iljidcXU+c7DAGBPkYyJkA11SvXtuCosB/Foc=";
   };
 
   depsBuildBuild = [
@@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = with lib; {
-    changelog = "https://gitlab.gnome.org/GNOME/libadwaita/-/blob/${finalAttrs.src.rev}/NEWS";
+    changelog = "https://gitlab.gnome.org/GNOME/libadwaita/-/blob/${finalAttrs.src.tag}/NEWS";
     description = "Library to help with developing UI for mobile devices using GTK/GNOME";
     mainProgram = "adwaita-1-demo";
     homepage = "https://gitlab.gnome.org/GNOME/libadwaita";
