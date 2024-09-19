From: "Rukmal Weerawarana" <rukmal.weerawarana@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Ballerina 2201.9.2 -> 2201.10.0
Date: Thu, 19 Sep 2024 19:47:11 +0000
Message-ID: <343100.patch.bb1dc69cf5e5@nixpkgs.nixlore.dev>
In-Reply-To: <343100@nixpkgs.nixlore.dev>
References: <343100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343100/commits/bb1dc69cf5e59ce8ac7da16868c17a171dad534c
X-GitHub-Login: rukmal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Ballerina release to version 2201.10.0
---
 pkgs/development/compilers/ballerina/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ballerina/default.nix b/pkgs/development/compilers/ballerina/default.nix
index 6dd49281bb81..fc7b1142432d 100644
--- a/pkgs/development/compilers/ballerina/default.nix
+++ b/pkgs/development/compilers/ballerina/default.nix
@@ -1,6 +1,6 @@
 { ballerina, lib, writeText, runCommand, makeWrapper, fetchzip, stdenv, openjdk }:
 let
-  version = "2201.9.2";
+  version = "2201.10.0";
   codeName = "swan-lake";
 in stdenv.mkDerivation {
   pname = "ballerina";
@@ -8,7 +8,7 @@ in stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://dist.ballerina.io/downloads/${version}/ballerina-${version}-${codeName}.zip";
-    hash = "sha256-J73fai5mPPNHk/wux4nhX3KsalxWER8nMqWovWgm6WA=";
+    hash = "sha256-S4GyxqrMa8JTBKYFyf3K3Ba88vcsFXWqpPtYP1O/dw0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
