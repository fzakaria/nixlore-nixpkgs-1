From: "Andreas" <asamonik@student.tugraz.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xlights: 2024.16 -> 2024.17
Date: Wed, 13 Nov 2024 11:30:30 +0000
Message-ID: <355646.patch.2528d14a3acd@nixpkgs.nixlore.dev>
In-Reply-To: <355646@nixpkgs.nixlore.dev>
References: <355646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355646/commits/2528d14a3acd2f5692a5decf3c9a69cb1e15438e
X-GitHub-Login: asamonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Andreas <asamonik@student.tugraz.at>
---
 pkgs/by-name/xl/xlights/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xl/xlights/package.nix b/pkgs/by-name/xl/xlights/package.nix
index ed0f3b0f30d3..6c56c72a5971 100644
--- a/pkgs/by-name/xl/xlights/package.nix
+++ b/pkgs/by-name/xl/xlights/package.nix
@@ -2,11 +2,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "xlights";
-  version = "2024.16";
+  version = "2024.17";
 
   src = fetchurl {
     url = "https://github.com/smeighan/xLights/releases/download/${version}/xLights-${version}-x86_64.AppImage";
-    hash = "sha256-r9NtNuPmc8J1y3MxA4oSdRmPKDQeDQENdKbNVlcGwAI=";
+    hash = "sha256-KirclA2BP+iya2/MRHphY2wvhBCgtpz5iMoEOaqX4HE=";
   };
 
   meta = {
