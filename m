From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stract: 0-unstable-2024-12-11 -> 0-unstable-2025-03-24
Date: Thu, 27 Mar 2025 16:16:44 +0000
Message-ID: <393768.patch.d69193b19611@nixpkgs.nixlore.dev>
In-Reply-To: <393768@nixpkgs.nixlore.dev>
References: <393768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393768/commits/d69193b19611e32680f0d644f898a2129a4ffc3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stract/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stract/package.nix b/pkgs/by-name/st/stract/package.nix
index bcd2b0fedfe7..59abb6c23de8 100644
--- a/pkgs/by-name/st/stract/package.nix
+++ b/pkgs/by-name/st/stract/package.nix
@@ -13,13 +13,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "stract";
-  version = "0-unstable-2024-12-11";
+  version = "0-unstable-2025-03-24";
 
   src = fetchFromGitHub {
     owner = "StractOrg";
     repo = "stract";
-    rev = "ecb495a66cf6c2f66d817803df38385a3001a38d";
-    hash = "sha256-UeIziIihDCjGoz2IdfROnO9/N82S4yextnF4Sbtrn24=";
+    rev = "8ac40b023e0a49f55cdd5b599841ea46d0503ec9";
+    hash = "sha256-HrZ70RuBToa5m2DJN3KDHFoWae2YqHGpy1imwi+xvCo=";
     fetchSubmodules = true;
   };
 
