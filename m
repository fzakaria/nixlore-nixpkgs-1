From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enchant: 2.6.9 -> 2.7.3
Date: Thu, 25 Apr 2024 21:17:33 +0000
Message-ID: <306856.patch.e2c580d111fb@nixpkgs.nixlore.dev>
In-Reply-To: <306856@nixpkgs.nixlore.dev>
References: <306856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306856/commits/e2c580d111fbbf16a1a94a9e1fd47ed883291de9
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://github.com/AbiWord/enchant/releases/tag/v2.7.0
- https://github.com/AbiWord/enchant/releases/tag/v2.7.1
- https://github.com/AbiWord/enchant/releases/tag/v2.7.2
- https://github.com/AbiWord/enchant/releases/tag/v2.7.3
---
 pkgs/development/libraries/enchant/2.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/enchant/2.x.nix b/pkgs/development/libraries/enchant/2.x.nix
index 2fa7aec062f3..f48eab893709 100644
--- a/pkgs/development/libraries/enchant/2.x.nix
+++ b/pkgs/development/libraries/enchant/2.x.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "enchant";
-  version = "2.6.9";
+  version = "2.7.3";
 
   outputs = [ "out" "dev" ];
 
   src = fetchurl {
     url = "https://github.com/AbiWord/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";
-    hash = "sha256-2aWhDcmzikOzoPoix27W67fgnrU1r/YpVK/NvUDv/2s=";
+    hash = "sha256-/mrUy+jHG5OE/975Yr5S1NK9Xr+2NRQ1uzkFQ9T3ix4=";
   };
 
   strictDeps = true;
