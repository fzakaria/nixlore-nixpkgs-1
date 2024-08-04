From: "Daniel S. Smetana" <daniel.smetana@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] canon-cups-ufr2: 5.90 -> 6.00
Date: Sun, 04 Aug 2024 11:02:40 +0000
Message-ID: <332213.patch.c6668dffc80c@nixpkgs.nixlore.dev>
In-Reply-To: <332213@nixpkgs.nixlore.dev>
References: <332213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332213/commits/c6668dffc80c0acb0797f24886d8a2eb3d5b37e6
X-GitHub-Login: dan-smetana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
