From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pocl: format with nixfmt-rfc-style
Date: Tue, 17 Oct 2023 22:39:49 +0000
Message-ID: <261736.patch.16284101b8e7@nixpkgs.nixlore.dev>
In-Reply-To: <261736@nixpkgs.nixlore.dev>
References: <261736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261736/commits/16284101b8e76c392569bdabd8a9974fca5e59c4
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocl/package.nix | 36 +++++++++++++++++---------------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
index 18d2c7c3a078..d3c58c00e21e 100644
--- a/pkgs/by-name/po/pocl/package.nix
+++ b/pkgs/by-name/po/pocl/package.nix
@@ -1,19 +1,20 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, nix-update-script
-, cmake
-, pkg-config
-, hwloc
-, llvmPackages
-, libxml2 # required for statically linked llvm
-, spirv-llvm-translator
-, spirv-tools
-, lttng-ust
-, ocl-icd
-, python3
-, runCommand
-, makeWrapper
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  pkg-config,
+  hwloc,
+  llvmPackages,
+  libxml2, # required for statically linked llvm
+  spirv-llvm-translator,
+  spirv-tools,
+  lttng-ust,
+  ocl-icd,
+  python3,
+  runCommand,
+  makeWrapper,
 }:
 
 let
@@ -32,7 +33,8 @@ let
         --add-flags "-L${stdenv.cc.cc.lib}/lib"
     done
   '';
-in stdenv.mkDerivation (finalAttrs: {
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "pocl";
   version = "6.0";
 
