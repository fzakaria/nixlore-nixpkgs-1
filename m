From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] adolc: format
Date: Fri, 08 Nov 2024 23:55:51 +0000
Message-ID: <354642.patch.c880f1f46bfe@nixpkgs.nixlore.dev>
In-Reply-To: <354642@nixpkgs.nixlore.dev>
References: <354642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354642/commits/c880f1f46bfefef53b792f1768ef6685e88c6fcb
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adolc/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adolc/package.nix b/pkgs/by-name/ad/adolc/package.nix
index 636c3ea177a0..1d86d28cefa9 100644
--- a/pkgs/by-name/ad/adolc/package.nix
+++ b/pkgs/by-name/ad/adolc/package.nix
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
