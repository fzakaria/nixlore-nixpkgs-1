From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modemmanager: remove unused udev input
Date: Wed, 08 May 2024 08:08:46 +0000
Message-ID: <310041.patch.3a3955f8ed13@nixpkgs.nixlore.dev>
In-Reply-To: <310041@nixpkgs.nixlore.dev>
References: <310041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310041/commits/3a3955f8ed13b909fa37667d098cf50cc130ad1e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only used to determine the default value of udevdir, which we
set explicitly.
---
 pkgs/tools/networking/modemmanager/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/networking/modemmanager/default.nix b/pkgs/tools/networking/modemmanager/default.nix
index 64d61f0e323c..2cc20fd3c3a5 100644
--- a/pkgs/tools/networking/modemmanager/default.nix
+++ b/pkgs/tools/networking/modemmanager/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , fetchFromGitLab
 , glib
-, udev
 , libgudev
 , polkit
 , ppp
@@ -55,7 +54,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     glib
-    udev
     libgudev
     polkit
     ppp
