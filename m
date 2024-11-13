From: "Andreas" <asamonik@student.tugraz.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] 2024.17 -> 2024.18
Date: Wed, 13 Nov 2024 11:30:32 +0000
Message-ID: <355646.patch.e65f4c7c1c5f@nixpkgs.nixlore.dev>
In-Reply-To: <355646@nixpkgs.nixlore.dev>
References: <355646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355646/commits/e65f4c7c1c5f12fca40bd82adc0a28246144d5fe
X-GitHub-Login: asamonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Andreas <asamonik@student.tugraz.at>
---
 pkgs/by-name/xl/xlights/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xl/xlights/package.nix b/pkgs/by-name/xl/xlights/package.nix
index 6c56c72a5971..173e47248b8e 100644
--- a/pkgs/by-name/xl/xlights/package.nix
+++ b/pkgs/by-name/xl/xlights/package.nix
@@ -2,11 +2,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "xlights";
-  version = "2024.17";
+  version = "2024.18";
 
   src = fetchurl {
     url = "https://github.com/smeighan/xLights/releases/download/${version}/xLights-${version}-x86_64.AppImage";
-    hash = "sha256-KirclA2BP+iya2/MRHphY2wvhBCgtpz5iMoEOaqX4HE=";
+    hash = "sha256-zwOsZG7YU00wz2ZUbOVgGNQxRU81nURjW+B+XTruOuQ=";
   };
 
   meta = {
