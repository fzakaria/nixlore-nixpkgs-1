From: "huggy" <i@huggy.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mp4fpsmod: fmt with `nixfmt-rfc-style`
Date: Sat, 10 Aug 2024 08:14:21 +0000
Message-ID: <333632.patch.9de18ef3ca92@nixpkgs.nixlore.dev>
In-Reply-To: <333632@nixpkgs.nixlore.dev>
References: <333632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333632/commits/9de18ef3ca9207b69e7adacc17b286318fe35058
X-GitHub-Login: makeding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mp4fpsmod/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mp4fpsmod/package.nix b/pkgs/by-name/mp/mp4fpsmod/package.nix
index c130736e1ca2..c1d8f556e36d 100644
--- a/pkgs/by-name/mp/mp4fpsmod/package.nix
+++ b/pkgs/by-name/mp/mp4fpsmod/package.nix
@@ -1,4 +1,10 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, ... }@args:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  ...
+}@args:
 
 stdenv.mkDerivation rec {
   pname = "mp4fpsmod";
@@ -23,8 +29,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Tiny mp4 time code editor";
-    longDescription =
-      "Tiny mp4 time code editor. You can use this for changing fps, delaying audio tracks, executing DTS compression, extracting time codes of mp4.";
+    longDescription = "Tiny mp4 time code editor. You can use this for changing fps, delaying audio tracks, executing DTS compression, extracting time codes of mp4.";
     homepage = "https://github.com/nu774/mp4fpsmod";
     license = with lib.licenses; [
       # All files are distributed as Public Domain, except for the followings:
