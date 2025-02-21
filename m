From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] servo: 0-unstable-2025-02-19 -> 0-unstable-2025-02-20
Date: Fri, 21 Feb 2025 01:32:20 +0000
Message-ID: <383807.patch.178a2484daf9@nixpkgs.nixlore.dev>
In-Reply-To: <383807@nixpkgs.nixlore.dev>
References: <383807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383807/commits/178a2484daf9698a514e1ef50d968d912354cf2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/servo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 230437090a66..14a305602229 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -62,17 +62,17 @@ in
 
 rustPlatform.buildRustPackage {
   pname = "servo";
-  version = "0-unstable-2025-02-19";
+  version = "0-unstable-2025-02-20";
 
   src = fetchFromGitHub {
     owner = "servo";
     repo = "servo";
-    rev = "5ff588429f3912c08d7f744a9cccfeae392592cd";
-    hash = "sha256-URX/jc6zr7BCENYmwO4h7SWLp/+wsVJNyyoCcXpvVEs=";
+    rev = "54b5c7b632ecb48f134b232ee1b9aa8bc8c286c0";
+    hash = "sha256-MHxGL7NFa6+QexeBITy0WPcBLCO6NrnPOEBlJMF7iZA=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-bwg1FipNkdAI+1V2PhppP31nOCUPl7vKBrroFjlvq2Y=";
+  cargoHash = "sha256-ZVHM+z1ZYAu6GIar602FoAB77EhbjV3Mf9oFHe5q3LY=";
 
   postPatch = ''
     # Remap absolute path between modules to include SEMVER
