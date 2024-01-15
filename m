From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libphonenumber: make pname consistent
Date: Mon, 15 Jan 2024 16:35:32 +0000
Message-ID: <281168.patch.c5c4b0c5e889@nixpkgs.nixlore.dev>
In-Reply-To: <281168@nixpkgs.nixlore.dev>
References: <281168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281168/commits/c5c4b0c5e8899cc42086d674426bc7f8f223d5d3
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... with attr and project name.

Also mentioned in https://github.com/NixOS/nixpkgs/issues/276443
---
 pkgs/development/libraries/libphonenumber/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libphonenumber/default.nix b/pkgs/development/libraries/libphonenumber/default.nix
index a9b0df3304be..373ceaf04354 100644
--- a/pkgs/development/libraries/libphonenumber/default.nix
+++ b/pkgs/development/libraries/libphonenumber/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, cmake, gtest, boost, pkg-config, protobuf, icu, Foundation, buildPackages }:
 
 stdenv.mkDerivation rec {
-  pname = "phonenumber";
+  pname = "libphonenumber";
   version = "8.12.37";
 
   src = fetchFromGitHub {
