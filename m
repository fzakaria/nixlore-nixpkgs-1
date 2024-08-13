From: "Alan Groot" <alan.groot@openanalytics.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.DGP4LCF: add dependencies
Date: Tue, 13 Aug 2024 12:02:50 +0000
Message-ID: <334367.patch.10c46625fe2d@nixpkgs.nixlore.dev>
In-Reply-To: <334367@nixpkgs.nixlore.dev>
References: <334367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334367/commits/10c46625fe2d0f5bd95a90e97cf4f2c5ee8fcd6e
X-GitHub-Login: alan-groot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index ae3a2f69e156..d22504e71a47 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -799,6 +799,7 @@ let
     vapour = with pkgs; [ proj.dev gdal ];
     MedianaDesigner = [ pkgs.zlib.dev ];
     ChemmineOB = [ pkgs.eigen ];
+    DGP4LCF = [ pkgs.lapack pkgs.blas ];
   };
 
   packagesRequiringX = [
