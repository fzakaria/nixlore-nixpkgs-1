From: "V" <v@anomalous.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] libfprint: 1.94.6 -> 1.94.7
Date: Thu, 28 Mar 2024 01:39:50 +0000
Message-ID: <299624.patch.6db6f3ab4843@nixpkgs.nixlore.dev>
In-Reply-To: <299624@nixpkgs.nixlore.dev>
References: <299624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299624/commits/6db6f3ab4843474a1a046b8586ca800acdbab45b
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change-Id: Ibfafd64c95ac1a0c9355634dad2737d19c5fd21c
---
 pkgs/development/libraries/libfprint/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libfprint/default.nix b/pkgs/development/libraries/libfprint/default.nix
index 41eef399162a..3b1d0847e31c 100644
--- a/pkgs/development/libraries/libfprint/default.nix
+++ b/pkgs/development/libraries/libfprint/default.nix
@@ -9,7 +9,6 @@
 , glib
 , nss
 , gobject-introspection
-, coreutils
 , cairo
 , libgudev
 , gtk-doc
@@ -19,7 +18,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libfprint";
-  version = "1.94.6";
+  version = "1.94.7";
   outputs = [ "out" "devdoc" ];
 
   src = fetchFromGitLab {
@@ -27,7 +26,7 @@ stdenv.mkDerivation rec {
     owner = "libfprint";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-lDnAXWukBZSo8X6UEVR2nOMeVUi/ahnJgx2cP+vykZ8=";
+    hash = "sha256-OM26B9mQLNyjBKMgA3DMrvfWQ8K6aIaJLdiTXXMYvXA=";
   };
 
   postPatch = ''
