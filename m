From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/30] guile-lzma: refactor
Date: Fri, 04 Oct 2024 16:38:31 +0000
Message-ID: <346464.patch.0692d2c9ecfb@nixpkgs.nixlore.dev>
In-Reply-To: <346464@nixpkgs.nixlore.dev>
References: <346464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346464/commits/0692d2c9ecfbd13e516ae847520872459dd19688
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-lzma/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gu/guile-lzma/package.nix b/pkgs/by-name/gu/guile-lzma/package.nix
index 9f7b941f068f..2149ed422759 100644
--- a/pkgs/by-name/gu/guile-lzma/package.nix
+++ b/pkgs/by-name/gu/guile-lzma/package.nix
@@ -1,10 +1,11 @@
-{ stdenv
-, lib
-, fetchurl
-, xz
-, pkg-config
-, guile
-, scheme-bytestructures
+{
+  stdenv,
+  lib,
+  fetchurl,
+  xz,
+  pkg-config,
+  guile,
+  scheme-bytestructures,
 }:
 
 stdenv.mkDerivation rec {
