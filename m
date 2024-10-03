From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] adolc: format
Date: Thu, 03 Oct 2024 01:21:58 +0000
Message-ID: <346040.patch.d56095612286@nixpkgs.nixlore.dev>
In-Reply-To: <346040@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040/commits/d560956122863e671f5d9abdfd5ead5bd6d8e321
X-GitHub-Login: vandrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/adolc/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/adolc/default.nix b/pkgs/applications/science/math/adolc/default.nix
index 636c3ea177a0..1d86d28cefa9 100644
--- a/pkgs/applications/science/math/adolc/default.nix
+++ b/pkgs/applications/science/math/adolc/default.nix
@@ -1,4 +1,8 @@
-{ lib, stdenv, fetchFromGitHub }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
 
 stdenv.mkDerivation rec {
   pname = "adolc";
@@ -20,4 +24,3 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
   };
 }
-
