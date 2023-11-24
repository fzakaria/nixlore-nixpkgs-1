From: "Jake Arkinstall" <65358059+jake-arkinstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Removed erroneous whitespace in all-packages.nix
Date: Fri, 24 Nov 2023 17:42:26 +0000
Message-ID: <269686.patch.ec47f4d36c23@nixpkgs.nixlore.dev>
In-Reply-To: <269686@nixpkgs.nixlore.dev>
References: <269686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269686/commits/ec47f4d36c23bc44e650479ef0994ba617f1dca6
X-GitHub-Login: jake-arkinstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 255584db3553..e9daabe36fab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34898,7 +34898,7 @@ with pkgs;
   qcad = libsForQt5.callPackage ../applications/misc/qcad { };
 
   qcomicbook = libsForQt5.callPackage ../applications/graphics/qcomicbook { };
-  
+ 
   qcustomplot = callPackage ../applications/graphics/qcustomplot { };
 
   qelectrotech = libsForQt5.callPackage ../applications/misc/qelectrotech { };
