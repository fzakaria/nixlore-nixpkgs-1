From: "Kamillaova" <me@kamillaova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] postfixadmin: format with nixfmt-rfc-style
Date: Fri, 06 Dec 2024 17:45:40 +0000
Message-ID: <362517.patch.d8124c0733a8@nixpkgs.nixlore.dev>
In-Reply-To: <362517@nixpkgs.nixlore.dev>
References: <362517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362517/commits/d8124c0733a8f11bce9f933dac459dd8d099ae93
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postfixadmin/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postfixadmin/package.nix b/pkgs/by-name/po/postfixadmin/package.nix
index 26628e13ea08..f2a35ce0fba2 100644
--- a/pkgs/by-name/po/postfixadmin/package.nix
+++ b/pkgs/by-name/po/postfixadmin/package.nix
@@ -1,5 +1,9 @@
-{ fetchFromGitHub, stdenv, lib, nixosTests }:
-
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nixosTests,
+}:
 stdenv.mkDerivation rec {
   pname = "postfixadmin";
   version = "3.3.13";
