From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wings: format via nixfmt
Date: Fri, 08 Nov 2024 16:36:01 +0000
Message-ID: <354534.patch.3d055d1b5a96@nixpkgs.nixlore.dev>
In-Reply-To: <354534@nixpkgs.nixlore.dev>
References: <354534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354534/commits/3d055d1b5a96f9f4db60725551ed0beca02a88a5
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wings/package.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wings/package.nix b/pkgs/by-name/wi/wings/package.nix
index 85237c94846a..383fb5b4a435 100644
--- a/pkgs/by-name/wi/wings/package.nix
+++ b/pkgs/by-name/wi/wings/package.nix
@@ -1,4 +1,14 @@
-{ lib, stdenv, fetchurl, fetchpatch, erlang, cl, libGL, libGLU, runtimeShell }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  erlang,
+  cl,
+  libGL,
+  libGLU,
+  runtimeShell,
+}:
 
 stdenv.mkDerivation rec {
   pname = "wings";
@@ -27,7 +37,12 @@ stdenv.mkDerivation rec {
     find . -type f -name "*.[eh]rl" -exec sed -i 's,wings/intl_tools/,../intl_tools/,' {} \;
   '';
 
-  buildInputs = [ erlang cl libGL libGLU ];
+  buildInputs = [
+    erlang
+    cl
+    libGL
+    libGLU
+  ];
 
   ERL_LIBS = "${cl}/lib/erlang/lib";
 
