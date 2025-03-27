From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] overskride: 0.6.1 -> 0.6.2
Date: Thu, 27 Mar 2025 16:14:20 +0000
Message-ID: <393766.patch.a52594f12bc0@nixpkgs.nixlore.dev>
In-Reply-To: <393766@nixpkgs.nixlore.dev>
References: <393766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393766/commits/a52594f12bc03a86aad8a647712127e05ee5e3f7
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overskride/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ov/overskride/package.nix b/pkgs/by-name/ov/overskride/package.nix
index df9cef98e404..7dab3ff5701f 100644
--- a/pkgs/by-name/ov/overskride/package.nix
+++ b/pkgs/by-name/ov/overskride/package.nix
@@ -21,7 +21,7 @@ let
 
   owner = "kaii-lb";
   name = "overskride";
-  version = "0.6.1";
+  version = "0.6.2";
 
 in
 rustPlatform.buildRustPackage {
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage {
     inherit owner;
     repo = name;
     rev = "v${version}";
-    hash = "sha256-SqaPhub/HwZz7uBg/kevH8LvPDVLgRd/Rvi03ivNrRc=";
+    hash = "sha256-eMT0wNTpW75V08rmwFtU6NkmZ4auiujzYgbcktewNcI=";
   };
 
   useFetchCargoVendor = true;
