From: =?utf-8?q?Rommel_Mart=C3=ADnez?= <rommel.martinez@valmiz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emem: 0.2.50 -> 0.2.51
Date: Thu, 06 Feb 2025 14:28:34 +0000
Message-ID: <379846.patch.4d5b50ec084a@nixpkgs.nixlore.dev>
In-Reply-To: <379846@nixpkgs.nixlore.dev>
References: <379846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379846/commits/4d5b50ec084af1ea51eb951b47548b6a7f99dd93
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emem/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/em/emem/package.nix b/pkgs/by-name/em/emem/package.nix
index 4fa8d670c4c5..48dfc7335c62 100644
--- a/pkgs/by-name/em/emem/package.nix
+++ b/pkgs/by-name/em/emem/package.nix
@@ -1,19 +1,15 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  jdk,
-}:
+{ lib, stdenv, fetchurl, jdk, }:
 
 stdenv.mkDerivation rec {
   pname = "emem";
-  version = "0.2.50";
+  version = "0.2.51";
 
   inherit jdk;
 
   src = fetchurl {
-    url = "https://github.com/ebzzry/${pname}/releases/download/v${version}/${pname}.jar";
-    sha256 = "18x3s3jrph8k3pc75jgwkfqazygpsx93zjxx68zms58my17cybh1";
+    url =
+      "https://github.com/ebzzry/${pname}/releases/download/v${version}/${pname}.jar";
+    sha256 = "1kp19wplrjzq8w9lky5m8c72xmvrbrfx9sv0w2qhzya01faivsz5";
   };
 
   dontUnpack = true;
