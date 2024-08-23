From: "Matteo Pacini" <m@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bwbasic: fixed darwin build
Date: Fri, 23 Aug 2024 09:03:04 +0000
Message-ID: <336730.patch.d956ce0645a6@nixpkgs.nixlore.dev>
In-Reply-To: <336730@nixpkgs.nixlore.dev>
References: <336730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336730/commits/d956ce0645a6ba98df1500d3c67c9a564729988d
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/bwbasic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/bwbasic/default.nix b/pkgs/development/interpreters/bwbasic/default.nix
index a99570888991..4eb5d7dd1312 100644
--- a/pkgs/development/interpreters/bwbasic/default.nix
+++ b/pkgs/development/interpreters/bwbasic/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, dos2unix, fetchurl, unzip }:
+{ lib, gccStdenv, dos2unix, fetchurl, unzip }:
 
-stdenv.mkDerivation rec {
+gccStdenv.mkDerivation rec {
   pname = "bwbasic";
   version = "3.20";
 
