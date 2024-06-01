From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rPackages.arcgisplaces: fix build
Date: Sat, 01 Jun 2024 09:16:05 +0000
Message-ID: <316364.patch.69b21aa8778d@nixpkgs.nixlore.dev>
In-Reply-To: <316364@nixpkgs.nixlore.dev>
References: <316364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316364/commits/69b21aa8778dd0c7f4a1ad0a6e807d0b7ad7580d
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4c1b85fb68c1..2bc1ac3fdd7c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -466,6 +466,7 @@ let
     tok = [ pkgs.cargo ];
     arcgisutils = with pkgs; [ cargo rustc ];
     arcgisgeocode = with pkgs; [ cargo rustc ];
+    arcgisplaces = with pkgs; [ pkg-config openssl.dev cargo rustc ];
     apcf = with pkgs; [ geos ];
     SemiCompRisks = [ pkgs.gsl ];
     showtext = with pkgs; [ zlib libpng icu freetype.dev ];
