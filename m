From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsclock: 0.1.11 -> 0.1.12
Date: Tue, 25 Mar 2025 13:28:54 +0000
Message-ID: <393077.patch.f21836332b5c@nixpkgs.nixlore.dev>
In-Reply-To: <393077@nixpkgs.nixlore.dev>
References: <393077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393077/commits/f21836332b5c6b14511c52cf60e8349d96774022
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsclock/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rsclock/package.nix b/pkgs/by-name/rs/rsclock/package.nix
index c63bff7d345a..2df0891f8a14 100644
--- a/pkgs/by-name/rs/rsclock/package.nix
+++ b/pkgs/by-name/rs/rsclock/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rsClock";
-  version = "0.1.11";
+  version = "0.1.12";
 
   src = fetchFromGitHub {
     owner = "valebes";
     repo = "rsClock";
     rev = "v${version}";
-    sha256 = "sha256-z+WGi1Jl+YkdAc4Nu818vi+OXg54GfAM6PbWYkgptpo=";
+    sha256 = "sha256-l5750zP90KnB+OIg1WOikQ6OgQZK4iwVvGBN3jegjGc=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-Dt3TCqQWwBcQ/6ZGhsMS7aA0jsvxRrdYkKSwynOlad8=";
+  cargoHash = "sha256-Bnec98FEG2aWUa2IoBOLy0K6mqggcSwOBL3S5+0mSkU=";
 
   meta = with lib; {
     description = "Simple terminal clock written in Rust";
