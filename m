From: "lopqto" <morpix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lens-desktop 2024.11.261604 -> 2025.5.81206
Date: Mon, 19 May 2025 06:43:14 +0000
Message-ID: <408617.patch.1b7ba408da48@nixpkgs.nixlore.dev>
In-Reply-To: <408617@nixpkgs.nixlore.dev>
References: <408617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408617/commits/1b7ba408da48e22409dc7411e48a46043378c896
X-GitHub-Login: lopqto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lens/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/le/lens/package.nix b/pkgs/by-name/le/lens/package.nix
index 34d68055f8b8..e78a94ba6157 100644
--- a/pkgs/by-name/le/lens/package.nix
+++ b/pkgs/by-name/le/lens/package.nix
@@ -8,20 +8,20 @@
 let
 
   pname = "lens-desktop";
-  version = "2024.11.261604";
+  version = "2025.5.81206";
 
   sources = {
     x86_64-linux = {
       url = "https://api.k8slens.dev/binaries/Lens-${version}-latest.x86_64.AppImage";
-      hash = "sha256-AbuEU5gOckVU+eDIFnomc7ryLq68ihuk3c0XosoJp74=";
+      hash = "sha256-JZtG3UWG2kZ8CDArElZE+dhVNBlW1WBSamwSjVpu9rw=";
     };
     x86_64-darwin = {
       url = "https://api.k8slens.dev/binaries/Lens-${version}-latest.dmg";
-      hash = "sha256-MQQRGTCe+LEHXJi6zjnpENbtlWNP+XVH9rWXRMk+26w=";
+      hash = "sha256-Ncj/h27fTJGasXY/qLv0JH/hy0ZjlNVi2tWTnbFNISU=";
     };
     aarch64-darwin = {
       url = "https://api.k8slens.dev/binaries/Lens-${version}-latest-arm64.dmg";
-      hash = "sha256-aakJCLnQBAnUdrrniTcahS+q3/kP09mlaPTV8FW5afI=";
+      hash = "sha256-YHNOtDl7nOFazWEXKj4HTY3fweVQa+hQczBWMY2oH5s=";
     };
   };
 
