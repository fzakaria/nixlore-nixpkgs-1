From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vid-stab: Format using nixfmt-rfc-style
Date: Sat, 07 Sep 2024 12:34:37 +0000
Message-ID: <340300.patch.6d68359a9160@nixpkgs.nixlore.dev>
In-Reply-To: <340300@nixpkgs.nixlore.dev>
References: <340300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340300/commits/6d68359a9160ee4a2c6e4567889b327785063101
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vid-stab/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vid-stab/package.nix b/pkgs/by-name/vi/vid-stab/package.nix
index 24e81bc05a41..0d05d7cbdbd2 100644
--- a/pkgs/by-name/vi/vid-stab/package.nix
+++ b/pkgs/by-name/vi/vid-stab/package.nix
@@ -1,4 +1,10 @@
-{ lib, stdenv, fetchFromGitHub, cmake, llvmPackages }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  llvmPackages,
+}:
 
 stdenv.mkDerivation rec {
   pname = "vid.stab";
