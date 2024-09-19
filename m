From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] signond: format with nixfmt-rfc-style
Date: Thu, 19 Sep 2024 13:10:15 +0000
Message-ID: <343023.patch.484868e4013f@nixpkgs.nixlore.dev>
In-Reply-To: <343023@nixpkgs.nixlore.dev>
References: <343023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343023/commits/484868e4013fadd5128eddd932c0f71556b05341
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/signond/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/signond/default.nix b/pkgs/development/libraries/signond/default.nix
index 5e9e53855313..4c442247cd0d 100644
--- a/pkgs/development/libraries/signond/default.nix
+++ b/pkgs/development/libraries/signond/default.nix
@@ -1,4 +1,12 @@
-{ stdenv, lib, fetchFromGitLab, qmake, qtbase, wrapQtAppsHook, doxygen }:
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  qmake,
+  qtbase,
+  wrapQtAppsHook,
+  doxygen,
+}:
 
 stdenv.mkDerivation {
   pname = "signond";
@@ -32,3 +40,4 @@ stdenv.mkDerivation {
     platforms = platforms.linux;
   };
 }
+
