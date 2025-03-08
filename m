From: "souxd" <51197853+souxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixfmt
Date: Sat, 08 Mar 2025 00:12:17 +0000
Message-ID: <388088.patch.4db9ab9dd57a@nixpkgs.nixlore.dev>
In-Reply-To: <388088@nixpkgs.nixlore.dev>
References: <388088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388088/commits/4db9ab9dd57a696829db027510dbe6d8f706e300
X-GitHub-Login: souxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deutex/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/de/deutex/package.nix b/pkgs/by-name/de/deutex/package.nix
index 610a0dc4704f..95d30e54a916 100644
--- a/pkgs/by-name/de/deutex/package.nix
+++ b/pkgs/by-name/de/deutex/package.nix
@@ -1,9 +1,10 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, pkg-config
-, libpng
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  libpng,
 }:
 
 stdenv.mkDerivation rec {
@@ -26,7 +27,6 @@ stdenv.mkDerivation rec {
     libpng
   ];
 
-
   installPhase = ''
     mkdir -p $out/bin
     cp -r src/deutex $out/bin
