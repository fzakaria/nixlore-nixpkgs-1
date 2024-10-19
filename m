From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-geoip: 20240912 -> 20241012
Date: Sat, 19 Oct 2024 12:47:19 +0000
Message-ID: <349762.patch.f16e37c6927a@nixpkgs.nixlore.dev>
In-Reply-To: <349762@nixpkgs.nixlore.dev>
References: <349762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349762/commits/f16e37c6927a5ce72651a8ca3f017f0f3eac067f
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/clash-geoip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/misc/clash-geoip/default.nix b/pkgs/data/misc/clash-geoip/default.nix
index 885d952c3230..438fa5c3d771 100644
--- a/pkgs/data/misc/clash-geoip/default.nix
+++ b/pkgs/data/misc/clash-geoip/default.nix
@@ -2,11 +2,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "clash-geoip";
-  version = "20240912";
+  version = "20241012";
 
   src = fetchurl {
     url = "https://github.com/Dreamacro/maxmind-geoip/releases/download/${version}/Country.mmdb";
-    sha256 = "sha256-3Cxq5vA53g7+LUgvSneuq7UBjdKppvcVy3fh/cOwDI8=";
+    sha256 = "sha256-h+gS70sFQ1Kw9Oi42+aqFuv5ZOVw9+qOU0c24lX8o5I=";
   };
 
   dontUnpack = true;
