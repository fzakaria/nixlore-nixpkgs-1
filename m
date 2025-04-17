From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/61] rPackages.terra: fix build
Date: Thu, 17 Apr 2025 00:50:50 +0000
Message-ID: <399350.patch.773a75618dec@nixpkgs.nixlore.dev>
In-Reply-To: <399350@nixpkgs.nixlore.dev>
References: <399350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399350/commits/773a75618dec939aaef706b48be71cfd61966565
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index c0912fdb17e8..15b02ae246df 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -806,6 +806,7 @@ let
       gdal
       proj
       geos
+      netcdf
     ];
     tok = [ pkgs.cargo ];
     rshift = with pkgs; [
