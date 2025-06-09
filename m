From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] laszip_2: build with autoreconfHook
Date: Mon, 09 Jun 2025 08:45:58 +0000
Message-ID: <415234.patch.729082aead13@nixpkgs.nixlore.dev>
In-Reply-To: <415234@nixpkgs.nixlore.dev>
References: <415234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415234/commits/729082aead13d660bcb745c97c7e2aa724c8cabe
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/laszip_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/laszip_2/package.nix b/pkgs/by-name/la/laszip_2/package.nix
index d8b7915f23c4..887d0e7d1f96 100644
--- a/pkgs/by-name/la/laszip_2/package.nix
+++ b/pkgs/by-name/la/laszip_2/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  cmake,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-TXzse4oLjNX5R2xDR721iV+gW/rP5z3Zciv4OgxfeqA=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [ autoreconfHook ];
 
   meta = {
     description = "Turn quickly bulky LAS files into compact LAZ files without information loss";
