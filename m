From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iotools: Format package.nix
Date: Sat, 31 Aug 2024 19:41:35 +0000
Message-ID: <338674.patch.55f70de250b7@nixpkgs.nixlore.dev>
In-Reply-To: <338674@nixpkgs.nixlore.dev>
References: <338674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338674/commits/55f70de250b7d163147deba4f038ca5a535d82ca
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/io/iotools/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/io/iotools/package.nix b/pkgs/by-name/io/iotools/package.nix
index 17330d9c19cb..182b8f977913 100644
--- a/pkgs/by-name/io/iotools/package.nix
+++ b/pkgs/by-name/io/iotools/package.nix
@@ -1,4 +1,8 @@
-{ stdenv, lib, fetchFromGitHub }:
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+}:
 
 stdenv.mkDerivation rec {
   pname = "iotools";
@@ -11,7 +15,10 @@ stdenv.mkDerivation rec {
     sha256 = "0vymnah44d5bzsjhfmxkcrlrikkp0db22k7a1s8bknz7glk9fldn";
   };
 
-  makeFlags = [ "DEBUG=0" "STATIC=0" ];
+  makeFlags = [
+    "DEBUG=0"
+    "STATIC=0"
+  ];
 
   installPhase = ''
     install -Dm755 iotools -t $out/bin
@@ -30,7 +37,10 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/adurbin/iotools";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ felixsinger ];
-    platforms = [ "x86_64-linux" "i686-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
     mainProgram = "iotools";
   };
 }
