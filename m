From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seaview: 5.0.5 -> 5.1
Date: Wed, 26 Mar 2025 15:31:21 +0000
Message-ID: <393412.patch.9aff0fa5a39e@nixpkgs.nixlore.dev>
In-Reply-To: <393412@nixpkgs.nixlore.dev>
References: <393412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393412/commits/9aff0fa5a39eb7925213bbda1eb1a5a44bc83f44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seaview/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seaview/package.nix b/pkgs/by-name/se/seaview/package.nix
index 927489cabcdd..0b878abb8d41 100644
--- a/pkgs/by-name/se/seaview/package.nix
+++ b/pkgs/by-name/se/seaview/package.nix
@@ -8,12 +8,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "5.0.5";
+  version = "5.1";
   pname = "seaview";
 
   src = fetchurl {
     url = "ftp://pbil.univ-lyon1.fr/pub/mol_phylogeny/seaview/archive/seaview_${version}.tar.gz";
-    sha256 = "sha256-zo9emLpHiDv6kekbx55NOibxWN2Zg7XngzGkUqSx+PI=";
+    sha256 = "sha256-tL9YQB4wgUOCyCWxOkw+6oyinDFO1cSh9DRZt47W+Ys=";
   };
 
   buildInputs = [
