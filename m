From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devenv: 1.5 -> 1.5.1
Date: Wed, 16 Apr 2025 16:27:25 +0000
Message-ID: <399258.patch.166de9f16249@nixpkgs.nixlore.dev>
In-Reply-To: <399258@nixpkgs.nixlore.dev>
References: <399258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399258/commits/166de9f16249d2acd07c43247d4f69690f03b9d8
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devenv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index 38b949855124..068712cd7a11 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -26,7 +26,7 @@ let
     doInstallCheck = false;
   });
 
-  version = "1.5";
+  version = "1.5.1";
 in
 rustPlatform.buildRustPackage {
   pname = "devenv";
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage {
     owner = "cachix";
     repo = "devenv";
     rev = "v${version}";
-    hash = "sha256-bJlcIFcEhobOiaJsxub48fR8nIZDU4QK4FIycmDW2mk=";
+    hash = "sha256-ybqhaIuv8OU0f14Rr+1ilxE4iTCnguXi/60g4ys6JOI=";
   };
 
   useFetchCargoVendor = true;
