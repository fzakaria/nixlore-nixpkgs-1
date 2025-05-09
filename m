From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_011/100]_five-or-more:_3.32.3_=E2=86=92_48.alpha?=
Date: Fri, 09 May 2025 02:51:14 +0000
Message-ID: <405453.patch.c64255838f1d@nixpkgs.nixlore.dev>
In-Reply-To: <405453@nixpkgs.nixlore.dev>
References: <405453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405453/commits/c64255838f1da384d1d757a816205d3bac11d932
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/five-or-more/-/compare/3.32.3...48.alpha

The NEWS says "Migrated to GTK4" but this is later reverted.

Changelog-Reviewed-By: Bobby Rong <rjl931189261@126.com>
---
 pkgs/by-name/fi/five-or-more/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/five-or-more/package.nix b/pkgs/by-name/fi/five-or-more/package.nix
index ce2d37de4f0f..8f8717042297 100644
--- a/pkgs/by-name/fi/five-or-more/package.nix
+++ b/pkgs/by-name/fi/five-or-more/package.nix
@@ -19,11 +19,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "five-or-more";
-  version = "3.32.3";
+  version = "48.alpha";
 
   src = fetchurl {
     url = "mirror://gnome/sources/five-or-more/${lib.versions.major finalAttrs.version}/five-or-more-${finalAttrs.version}.tar.xz";
-    hash = "sha256-LRDXLu/esyS0R9YyrwwySW4l/BWjwB230vAMm1HQnvQ=";
+    hash = "sha256-L98o7qVvctKpmRAT89FVjRCG4lFMCw/tPM4Hp9GKa74=";
   };
 
   nativeBuildInputs = [
