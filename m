From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] jetring: use stdenvNoCC
Date: Sun, 26 Nov 2023 10:24:19 +0000
Message-ID: <270095.patch.23e88d2c7fda@nixpkgs.nixlore.dev>
In-Reply-To: <270095@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095/commits/23e88d2c7fdac9d5b6a6c764e3fbb4ec51d0f282
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetring/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jetring/package.nix b/pkgs/by-name/je/jetring/package.nix
index 8e9b146c43ae..6e01f75934f6 100644
--- a/pkgs/by-name/je/jetring/package.nix
+++ b/pkgs/by-name/je/jetring/package.nix
@@ -1,12 +1,12 @@
 { lib
-, stdenv
+, stdenvNoCC
 , fetchFromGitLab
 , gnupg
 , perl
 , jetring
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "jetring";
   version = "0.31";
 
