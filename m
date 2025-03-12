From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luau: 0.662 -> 0.664
Date: Wed, 12 Mar 2025 22:52:43 +0000
Message-ID: <389381.patch.c408b6cb7fb2@nixpkgs.nixlore.dev>
In-Reply-To: <389381@nixpkgs.nixlore.dev>
References: <389381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389381/commits/c408b6cb7fb277156581a5998579a04f55304c8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luau/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luau/package.nix b/pkgs/by-name/lu/luau/package.nix
index c64106598c90..e20e7930de13 100644
--- a/pkgs/by-name/lu/luau/package.nix
+++ b/pkgs/by-name/lu/luau/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "luau";
-  version = "0.662";
+  version = "0.664";
 
   src = fetchFromGitHub {
     owner = "luau-lang";
     repo = "luau";
     rev = version;
-    hash = "sha256-vlXN9MVkFCPRNSdreZoFzQ39mdaDEPWsjK4KxphkfLw=";
+    hash = "sha256-VmeUO7zkBG0NojzpnfR+eVzoRhNpJh+7HwEunL/Ylqw=";
   };
 
   nativeBuildInputs = [ cmake ];
