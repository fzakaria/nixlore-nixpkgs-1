From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cozy-drive: 3.41.0 -> 3.42.0
Date: Thu, 23 Jan 2025 02:52:14 +0000
Message-ID: <375982.patch.c81bee5136d4@nixpkgs.nixlore.dev>
In-Reply-To: <375982@nixpkgs.nixlore.dev>
References: <375982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375982/commits/c81bee5136d4ea2d1b5c1cbc3291022c809bd577
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozy-drive/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cozy-drive/package.nix b/pkgs/by-name/co/cozy-drive/package.nix
index 732356fdf543..78d40c796651 100644
--- a/pkgs/by-name/co/cozy-drive/package.nix
+++ b/pkgs/by-name/co/cozy-drive/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "cozydrive";
-  version = "3.41.0";
+  version = "3.42.0";
 
   src = fetchurl {
     url = "https://github.com/cozy-labs/cozy-desktop/releases/download/v${version}/Cozy-Drive-${version}-x86_64.AppImage";
-    sha256 = "sha256-cNjr6QpzugVSSS1QrL+KwU5V0KAcupezZZIIQuHBIC8=";
+    sha256 = "sha256-1MsRxLp+IZAoj9yqo5n0N1kfRYmYR2tjIjnlbRPrKH4=";
   };
   appimageContents = appimageTools.extract { inherit pname version src; };
 
