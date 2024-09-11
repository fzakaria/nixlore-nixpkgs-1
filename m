From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] Fix formatting again
Date: Wed, 11 Sep 2024 19:56:01 +0000
Message-ID: <341239.patch.53ecadce602f@nixpkgs.nixlore.dev>
In-Reply-To: <341239@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239/commits/53ecadce602f6f6ba2c1f10e09c1c771e3c19adc
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tacent/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/tacent/package.nix b/pkgs/by-name/ta/tacent/package.nix
index e1d14b40c1bc..00c343496569 100644
--- a/pkgs/by-name/ta/tacent/package.nix
+++ b/pkgs/by-name/ta/tacent/package.nix
@@ -1,4 +1,10 @@
-{ cmake, fetchFromGitHub, lib, ninja, stdenv, }:
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  ninja,
+  stdenv,
+}:
 
 stdenv.mkDerivation rec {
   pname = "tacent";
@@ -11,11 +17,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-z8VuJS8OaVw5CeO/udvBEmcURKIy1oWVYUv6Ai8lTI8=";
   };
 
-  nativeBuildInputs = [ cmake ninja ];
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
 
   meta = {
-    description =
-      "C++ library providing linear algebra and various utility functions";
+    description = "C++ library providing linear algebra and various utility functions";
     longDescription = ''
       A C++ library implementing linear algebra, text and file IO, UTF-N conversions,
       containers, image loading/saving, image quantization/filtering, command-line parsing, etc.
