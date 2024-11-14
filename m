From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] magic-enum: format
Date: Thu, 14 Nov 2024 11:50:11 +0000
Message-ID: <355892.patch.e7f3e4f536e7@nixpkgs.nixlore.dev>
In-Reply-To: <355892@nixpkgs.nixlore.dev>
References: <355892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355892/commits/e7f3e4f536e7e46253aafb1d64d7257527a60fdd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magic-enum/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/magic-enum/package.nix b/pkgs/by-name/ma/magic-enum/package.nix
index 9ce8fdae1284..cb5aa644b925 100644
--- a/pkgs/by-name/ma/magic-enum/package.nix
+++ b/pkgs/by-name/ma/magic-enum/package.nix
@@ -1,10 +1,11 @@
-{ fetchFromGitHub
-, lib
-, stdenv
-, cmake
-, nix-update-script
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  cmake,
+  nix-update-script,
 }:
-stdenv.mkDerivation rec{
+stdenv.mkDerivation rec {
   pname = "magic-enum";
   version = "0.9.7";
 
