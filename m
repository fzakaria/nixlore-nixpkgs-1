From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winetricks: add dependencies
Date: Sun, 13 Jul 2025 03:56:12 +0000
Message-ID: <424727.patch.406f48024813@nixpkgs.nixlore.dev>
In-Reply-To: <424727@nixpkgs.nixlore.dev>
References: <424727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424727/commits/406f480248130130bd1b6302d38582b0c4b2ee6a
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/winetricks.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/emulators/wine/winetricks.nix b/pkgs/applications/emulators/wine/winetricks.nix
index dee2a107e9d2..76e9ee4b621f 100644
--- a/pkgs/applications/emulators/wine/winetricks.nix
+++ b/pkgs/applications/emulators/wine/winetricks.nix
@@ -13,6 +13,9 @@
   gnused,
   gnugrep,
   bash,
+  gawk,
+  gnutar,
+  gzip,
 }:
 
 stdenv.mkDerivation rec {
@@ -39,6 +42,9 @@ stdenv.mkDerivation rec {
     gnused
     gnugrep
     bash
+    gawk
+    gnutar
+    gzip
   ];
 
   makeFlags = [ "PREFIX=$(out)" ];
