From: "Daniel S. Smetana" <daniel.smetana@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] canon-cups-ufr2: 5.90 -> 6.00
Date: Thu, 05 Dec 2024 16:59:45 +0000
Message-ID: <362129.patch.b2e3d297a0cb@nixpkgs.nixlore.dev>
In-Reply-To: <362129@nixpkgs.nixlore.dev>
References: <362129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362129/commits/b2e3d297a0cb88fb501fb6530a003da4bf5e6c4b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c6668dffc80c0acb0797f24886d8a2eb3d5b37e6)
---
 pkgs/by-name/ca/canon-cups-ufr2/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/canon-cups-ufr2/package.nix b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
index e39bcf05e427..fa8bbafa5ac2 100644
--- a/pkgs/by-name/ca/canon-cups-ufr2/package.nix
+++ b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
@@ -30,15 +30,15 @@ let
   ld64 = "${stdenv.cc}/nix-support/dynamic-linker";
   libs = pkgs: lib.makeLibraryPath buildInputs;
 
-  version = "5.90";
-  dl = "8/0100007658/40";
+  version = "6.00";
+  dl = "0/0100009240/34";
   suffix1 = "m17n";
-  suffix2 = "03";
+  suffix2 = "00";
 
   versionNoDots = builtins.replaceStrings [ "." ] [ "" ] version;
   src_canon = fetchurl {
     url = "http://gdlp01.c-wss.com/gds/${dl}/linux-UFRII-drv-v${versionNoDots}-${suffix1}-${suffix2}.tar.gz";
-    hash = "sha256-HvuRQYqkHRCwfajSJPridDcADq7VkYwBEo4qr9W5mqA=";
+    hash = "sha256-JQAe/avYG+9TAsH26UGai6u8/upRXwZrGBc/hd4jZe8=";
   };
 
   buildInputs = [ cups zlib jbigkit glib gtk3 libxml2 gdk-pixbuf pango cairo atk ];
