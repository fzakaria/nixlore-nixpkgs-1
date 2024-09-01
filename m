From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] tomlplusplus: format code
Date: Sun, 01 Sep 2024 14:52:08 +0000
Message-ID: <338825.patch.6d3f057365a4@nixpkgs.nixlore.dev>
In-Reply-To: <338825@nixpkgs.nixlore.dev>
References: <338825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338825/commits/6d3f057365a40895b22c9b5eff5be34b8fb89d8b
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../libraries/tomlplusplus/default.nix        | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/tomlplusplus/default.nix b/pkgs/development/libraries/tomlplusplus/default.nix
index dda352d0769f..2dd63ce9d9de 100644
--- a/pkgs/development/libraries/tomlplusplus/default.nix
+++ b/pkgs/development/libraries/tomlplusplus/default.nix
@@ -1,9 +1,10 @@
-{ lib
-, stdenv
-, meson
-, cmake
-, ninja
-, fetchFromGitHub
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  meson,
+  ninja,
+  stdenv,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,7 +18,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-h5tbO0Rv2tZezY58yUbyRVpsfRjY3i+5TPkkxr6La8M=";
   };
 
-  nativeBuildInputs = [ meson cmake ninja ];
+  nativeBuildInputs = [
+    meson
+    cmake
+    ninja
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/marzer/tomlplusplus";
