From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] rPackages.arcgisgeocode: fix build
Date: Wed, 12 Jun 2024 21:27:28 +0000
Message-ID: <319388.patch.3895812b01ee@nixpkgs.nixlore.dev>
In-Reply-To: <319388@nixpkgs.nixlore.dev>
References: <319388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319388/commits/3895812b01eeba03afbac3e9b607588890d0f8bf
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f12bf96a8ee7..4c1b85fb68c1 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -465,6 +465,7 @@ let
     terra = with pkgs; [ gdal proj geos ];
     tok = [ pkgs.cargo ];
     arcgisutils = with pkgs; [ cargo rustc ];
+    arcgisgeocode = with pkgs; [ cargo rustc ];
     apcf = with pkgs; [ geos ];
     SemiCompRisks = [ pkgs.gsl ];
     showtext = with pkgs; [ zlib libpng icu freetype.dev ];
