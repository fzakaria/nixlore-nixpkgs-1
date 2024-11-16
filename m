From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ghc_filesystem: format with nixfmt
Date: Sat, 16 Nov 2024 03:38:25 +0000
Message-ID: <356345.patch.2f1894aebfa9@nixpkgs.nixlore.dev>
In-Reply-To: <356345@nixpkgs.nixlore.dev>
References: <356345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356345/commits/2f1894aebfa9e089d7d086e4c5d9b3666957bc6a
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghc_filesystem/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghc_filesystem/package.nix b/pkgs/by-name/gh/ghc_filesystem/package.nix
index 03e51ec62f26..ea34b280c537 100644
--- a/pkgs/by-name/gh/ghc_filesystem/package.nix
+++ b/pkgs/by-name/gh/ghc_filesystem/package.nix
@@ -1,4 +1,10 @@
-{ stdenv, lib, apple-sdk_11, cmake, fetchFromGitHub }:
+{
+  stdenv,
+  lib,
+  apple-sdk_11,
+  cmake,
+  fetchFromGitHub,
+}:
 
 stdenv.mkDerivation rec {
   pname = "filesystem";
