From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] Fix formatting
Date: Wed, 11 Sep 2024 19:56:00 +0000
Message-ID: <341239.patch.3243543030d8@nixpkgs.nixlore.dev>
In-Reply-To: <341239@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239/commits/3243543030d8bc5543451f9b5aeddc693f579fd7
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll squash this later
---
 pkgs/by-name/ta/tacent/package.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ta/tacent/package.nix b/pkgs/by-name/ta/tacent/package.nix
index 9f32779c97f9..e1d14b40c1bc 100644
--- a/pkgs/by-name/ta/tacent/package.nix
+++ b/pkgs/by-name/ta/tacent/package.nix
@@ -1,10 +1,4 @@
-{
-  cmake,
-  fetchFromGitHub,
-  lib,
-  ninja,
-  stdenv,
-}:
+{ cmake, fetchFromGitHub, lib, ninja, stdenv, }:
 
 stdenv.mkDerivation rec {
   pname = "tacent";
@@ -13,17 +7,15 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "bluescan";
     repo = "tacent";
-    tag  = version;
+    tag = version;
     hash = "sha256-z8VuJS8OaVw5CeO/udvBEmcURKIy1oWVYUv6Ai8lTI8=";
   };
 
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
+  nativeBuildInputs = [ cmake ninja ];
 
   meta = {
-    description = "C++ library providing linear algebra and various utility functions";
+    description =
+      "C++ library providing linear algebra and various utility functions";
     longDescription = ''
       A C++ library implementing linear algebra, text and file IO, UTF-N conversions,
       containers, image loading/saving, image quantization/filtering, command-line parsing, etc.
