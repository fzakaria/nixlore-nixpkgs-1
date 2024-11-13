From: "Tanvir" <tanvir.ahmed.tonoy@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bend: 0.2.36 -> 0.2.37
Date: Wed, 13 Nov 2024 08:51:03 +0000
Message-ID: <355621.patch.b787490eb57e@nixpkgs.nixlore.dev>
In-Reply-To: <355621@nixpkgs.nixlore.dev>
References: <355621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355621/commits/b787490eb57e4567555a19b9e32b43da82a216c8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bend/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bend/package.nix b/pkgs/by-name/be/bend/package.nix
index b337ef53fda0..7e5f1e8ffd47 100644
--- a/pkgs/by-name/be/bend/package.nix
+++ b/pkgs/by-name/be/bend/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "Bend";
-  version = "0.2.36";
+  version = "0.2.37";
 
   src = fetchFromGitHub {
     owner = "HigherOrderCO";
     repo = "Bend";
     rev = "refs/tags/${version}";
-    hash = "sha256-j4YMdeSxIbhp7xT42L42/y0ZncFPKBkxTh0LgO/RjkY=";
+    hash = "sha256-8uBEI9GKUETk8t6Oanb0OECe3MlJ486QnccOuhIxPuY=";
   };
 
-  cargoHash = "sha256-jPxPx/e6rv5REP+K1ZLg9ffJKKVNLqR/vd33xKs+Ut4=";
+  cargoHash = "sha256-GoBGsA8RCTIVMMHiAeRGJ+qPPNYrkPsBsOH0w1v6fgo=";
 
   nativeBuildInputs = [
     hvm
