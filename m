From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo-cli: 0.1.1 -> 0.2.0
Date: Wed, 26 Feb 2025 11:50:57 +0000
Message-ID: <385231.patch.40e841478ea2@nixpkgs.nixlore.dev>
In-Reply-To: <385231@nixpkgs.nixlore.dev>
References: <385231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385231/commits/40e841478ea2abb033ef9612aabeea2794976234
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9d27b89a2eb18396645f3d032fe13a244a3b04a)
---
 pkgs/by-name/fo/forgejo-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo-cli/package.nix b/pkgs/by-name/fo/forgejo-cli/package.nix
index ee49edd29110..aa21a9e937dd 100644
--- a/pkgs/by-name/fo/forgejo-cli/package.nix
+++ b/pkgs/by-name/fo/forgejo-cli/package.nix
@@ -11,7 +11,7 @@
   darwin,
 }:
 let
-  version = "0.1.1";
+  version = "0.2.0";
 in
 rustPlatform.buildRustPackage {
   pname = "forgejo-cli";
@@ -22,10 +22,10 @@ rustPlatform.buildRustPackage {
     owner = "Cyborus";
     repo = "forgejo-cli";
     rev = "v${version}";
-    hash = "sha256-367O4SpGA0gWM/IIJjIbCoi4+N/Vl58T5Jw/NVsE+7o=";
+    hash = "sha256-rHyPncAARIPakkv2/CD1/aF2G5AS9bb3T2x8QCQWl5o=";
   };
 
-  cargoHash = "sha256-F7UBLqMXYS8heJs1mdmiFTHUfgoMKEb+KV4tiDsIRDY=";
+  cargoHash = "sha256-kIOEUDJg7/08L9c/qt7NrT8U+xN3Ya5PBWPWmWj0Yx8=";
 
   nativeBuildInputs = [ pkg-config ];
 
