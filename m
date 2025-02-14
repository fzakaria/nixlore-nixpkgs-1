From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pcl: add GaetanLepage as maintainer
Date: Fri, 14 Feb 2025 12:15:10 +0000
Message-ID: <382027.patch.dd356dbd4587@nixpkgs.nixlore.dev>
In-Reply-To: <382027@nixpkgs.nixlore.dev>
References: <382027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382027/commits/dd356dbd4587d596cdd0ca4bcd43f43fdcff6946
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
index c3e954c034e5..c8e2372e994b 100644
--- a/pkgs/by-name/pc/pcl/package.nix
+++ b/pkgs/by-name/pc/pcl/package.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open project for 2D/3D image and point cloud processing";
     changelog = "https://github.com/PointCloudLibrary/pcl/blob/pcl-${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ GaetanLepage ];
     platforms = with lib.platforms; linux ++ darwin;
   };
 })
