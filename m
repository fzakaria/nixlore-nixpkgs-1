From: "Eric Drechsel" <eric@pdxhub.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Wed, 19 Jun 2024 02:09:18 +0000
Message-ID: <320916.patch.27a8d1d5299f@nixpkgs.nixlore.dev>
In-Reply-To: <320916@nixpkgs.nixlore.dev>
References: <320916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320916/commits/27a8d1d5299f2545556c720a71fe0e5e48163448
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/hy/hydra-menu/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hy/hydra-menu/package.nix b/pkgs/by-name/hy/hydra-menu/package.nix
index e1228f26f93d..c60b079c6000 100644
--- a/pkgs/by-name/hy/hydra-menu/package.nix
+++ b/pkgs/by-name/hy/hydra-menu/package.nix
@@ -1,4 +1,8 @@
-{ stdenv, lib, fetchFromGitHub }:
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+}:
 
 stdenv.mkDerivation rec {
   name = "hydra-menu";
@@ -8,7 +12,7 @@ stdenv.mkDerivation rec {
     owner = "emad-elsaid";
     repo = "hydra";
     rev = "92d59e3a440eb9ebe098551ba972c894b1601f7f";
-    sha256 = "dSwxIiFqfNp5OhTWl1OCc1XYgMG3pqYfXtQM7thvGOQ=";
+    hash = "sha256-dSwxIiFqfNp5OhTWl1OCc1XYgMG3pqYfXtQM7thvGOQ=";
   };
 
   makeFlags = [
@@ -17,9 +21,9 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    description = "A C implementation of Emacs Hydra to be used in the terminal.";
+    description = "C implementation of Emacs Hydra to be used in the terminal";
     homepage = "https://hydra.emadelsaid.com/";
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
     platforms = platforms.all;
     maintainers = with maintainers; [ edrex ];
   };
