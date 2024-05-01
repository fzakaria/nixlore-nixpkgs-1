From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] simutrans: fix pak96.hd; it's on their sourceforge now
Date: Wed, 01 May 2024 23:52:09 +0000
Message-ID: <308395.patch.a5b142059532@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395/commits/a5b14205953269eb69eca536cc81e14fbc232b77
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simutrans/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
index b083c619a408..6bc9e6ee1eea 100644
--- a/pkgs/by-name/si/simutrans/package.nix
+++ b/pkgs/by-name/si/simutrans/package.nix
@@ -190,10 +190,10 @@ let
           hash = "sha256-F1/1m4tNZKRxZMD9POrUj+HSnx9oSzr0cdssGifC3NM=";
         };
         "pak96.hd" = {
-          fetcher = fetchzip' { stripRoot = false; };
-          url = "https://hd.simutrans.com/release/PakHD_v04B_100-0.zip";
-          prefix = "/pakHD";
-          hash = "sha256-+/DZqRpYXEglM/NFAdGZR0TO9+aYTFhDMB5+9NEJeRk=";
+          basePath = "OldFiles";
+          srcPath = [ "PakHD_v04B_100-0.zip" ];
+          prefix = "/simutrans/pakHD";
+          hash = "sha256-koiCoM4YyhOC5sr6PMkvZrjoR5/o/QIFfito92S3uW0=";
         };
 
         pak128 = {
