From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libzim-glib: change zimlib to libzim
Date: Fri, 07 Mar 2025 14:31:09 +0000
Message-ID: <387922.patch.726102d362e9@nixpkgs.nixlore.dev>
In-Reply-To: <387922@nixpkgs.nixlore.dev>
References: <387922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387922/commits/726102d362e9a26121d8e5c08deb909651e608ff
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libzim-glib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libzim-glib/package.nix b/pkgs/by-name/li/libzim-glib/package.nix
index 183e4d030fab..2c5672318ff2 100644
--- a/pkgs/by-name/li/libzim-glib/package.nix
+++ b/pkgs/by-name/li/libzim-glib/package.nix
@@ -8,7 +8,7 @@
   pkg-config,
   gobject-introspection,
   glib,
-  zimlib,
+  libzim,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    zimlib
+    libzim
   ];
 
   # requires downloading test sample of a specific zimlib version
