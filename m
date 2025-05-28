From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xfce.catfish: 4.20.0 -> 4.20.1
Date: Wed, 28 May 2025 15:55:22 +0000
Message-ID: <411782.patch.3fc0e6bf2afa@nixpkgs.nixlore.dev>
In-Reply-To: <411782@nixpkgs.nixlore.dev>
References: <411782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411782/commits/3fc0e6bf2afa74c4db0b859736a243b9b822606c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/catfish/-/compare/catfish-4.20.0...catfish-4.20.1
---
 pkgs/desktops/xfce/applications/catfish/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/catfish/default.nix b/pkgs/desktops/xfce/applications/catfish/default.nix
index 23b20da18793..0102a1241999 100644
--- a/pkgs/desktops/xfce/applications/catfish/default.nix
+++ b/pkgs/desktops/xfce/applications/catfish/default.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  desktop-file-utils,
   gobject-introspection,
   meson,
   ninja,
@@ -19,18 +18,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "catfish";
-  version = "4.20.0";
+  version = "4.20.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "catfish";
     rev = "catfish-${finalAttrs.version}";
-    hash = "sha256-7ERE6R714OuqTjeNZw3K6HvQTA8OIglG6+8Kiawwzu8=";
+    hash = "sha256-mTAunc1GJLkSu+3oWD5+2sCQemWdVsUURlP09UkbVyw=";
   };
 
   nativeBuildInputs = [
-    desktop-file-utils
     gobject-introspection
     meson
     ninja
