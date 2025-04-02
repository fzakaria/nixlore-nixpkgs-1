From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gfold: 2025.2.1 -> 2025.4.0
Date: Wed, 02 Apr 2025 07:21:26 +0000
Message-ID: <395405.patch.1c487f520637@nixpkgs.nixlore.dev>
In-Reply-To: <395405@nixpkgs.nixlore.dev>
References: <395405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395405/commits/1c487f520637c313d6541542b1ffd7e8879c42ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gfold/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gf/gfold/package.nix b/pkgs/by-name/gf/gfold/package.nix
index 47387cbef479..9bd3a11726e9 100644
--- a/pkgs/by-name/gf/gfold/package.nix
+++ b/pkgs/by-name/gf/gfold/package.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "gfold";
-  version = "2025.2.1";
+  version = "2025.4.0";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
@@ -17,11 +17,11 @@ rustPlatform.buildRustPackage {
     owner = "nickgerace";
     repo = pname;
     rev = version;
-    hash = "sha256-WgSFLAhPJe7U4ovanqqxYArmPHmN+JRcVHjXYATV+wQ=";
+    hash = "sha256-7PnqhS80Ozh5ZQNQ8iYgCiFT0JDLzhA09NV1HgrCOww=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-zU6ixAlac5TKTVm4vc1qVDYtHVoNDildJpi+RrBwV9Y=";
+  cargoHash = "sha256-nGHJ96jFqG1pe3WUILPzm52HxrZYde2Z1p8N4DTaxlw=";
 
   passthru.tests.version = testers.testVersion {
     package = gfold;
