From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] opentracing-cpp: nixfmt-rfc-style
Date: Sun, 18 Aug 2024 03:13:52 +0000
Message-ID: <335500.patch.f6e4773618d7@nixpkgs.nixlore.dev>
In-Reply-To: <335500@nixpkgs.nixlore.dev>
References: <335500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335500/commits/f6e4773618d71384e68d07fd4e169b2dc7692f1c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opentracing-cpp/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/opentracing-cpp/default.nix b/pkgs/development/libraries/opentracing-cpp/default.nix
index 02703cb13f51..801021b8377e 100644
--- a/pkgs/development/libraries/opentracing-cpp/default.nix
+++ b/pkgs/development/libraries/opentracing-cpp/default.nix
@@ -1,4 +1,10 @@
-{ lib, stdenv, fetchFromGitHub, cmake }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
 stdenv.mkDerivation rec {
   pname = "opentracing-cpp";
   version = "1.6.0";
@@ -17,5 +23,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-
 }
