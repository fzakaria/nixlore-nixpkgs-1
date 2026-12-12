From: "kafu-densha" <git@kafu.observer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] cups: 2.4.20 -> 2.4.21
Date: Sat, 12 Dec 2026 15:19:44 +0000
Message-ID: <601400.patch.a7e8b8436d93@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/a7e8b8436d939f458c5995a24cfce35d1275b178
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151944.I-ly8Py2TSOp6Wo6d_XzM1qj5L0YKIlZN3_wsVBumos@z>

Diff: https://github.com/OpenPrinting/cups/compare/v2.4.20...v2.4.21

Changelog: https://github.com/OpenPrinting/cups/blob/v2.4.21/CHANGES.md
---
 pkgs/by-name/cu/cups/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index e14a82b24109..eab3805595ce 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -27,11 +27,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cups";
-  version = "2.4.20";
+  version = "2.4.21";
 
   src = fetchurl {
     url = "https://github.com/OpenPrinting/cups/releases/download/v${finalAttrs.version}/cups-${finalAttrs.version}-source.tar.gz";
-    hash = "sha256-q02c1/PlgGAJHSsklyIj1kAWdfEcSbZav09u8x3qIv8=";
+    hash = "sha256-fsSM8qgYJmox+MOMtMmGxon3d2YF3oOzUqVecoG+pw8=";
   };
 
   __structuredAttrs = true;
