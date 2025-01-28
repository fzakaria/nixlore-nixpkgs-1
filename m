From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wings: format
Date: Tue, 28 Jan 2025 18:52:21 +0000
Message-ID: <377610.patch.d171a77b551f@nixpkgs.nixlore.dev>
In-Reply-To: <377610@nixpkgs.nixlore.dev>
References: <377610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377610/commits/d171a77b551f4409a3f7a2cbb8443272de05e56d
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wings/package.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wings/package.nix b/pkgs/by-name/wi/wings/package.nix
index ee8df8dea284..572a72405535 100644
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
 
