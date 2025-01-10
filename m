From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lziprecover: 1.24 -> 1.25
Date: Fri, 10 Jan 2025 12:44:49 +0000
Message-ID: <372637.patch.147405600352@nixpkgs.nixlore.dev>
In-Reply-To: <372637@nixpkgs.nixlore.dev>
References: <372637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372637/commits/1474056003520a82e49760d2e8f7de3464f932dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lz/lziprecover/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lz/lziprecover/package.nix b/pkgs/by-name/lz/lziprecover/package.nix
index 6c9109e90478..4d4d9f6224e8 100644
--- a/pkgs/by-name/lz/lziprecover/package.nix
+++ b/pkgs/by-name/lz/lziprecover/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "lziprecover";
-  version = "1.24";
+  version = "1.25";
 
   src = fetchurl {
     url = "mirror://savannah/lzip/lziprecover/${pname}-${version}.tar.gz";
-    sha256 = "sha256-HWmc+u/pLrJiSjZSWAvK/gu7mP54GMJebegjvN0NRY8=";
+    sha256 = "sha256-TzkvnHgK4mbuPQ2xZrDxtNOuBwduQB3CsZncOg//i0U=";
   };
 
   configureFlags = [
