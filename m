From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/7]_cargo-profiler:_`sha256`_=E2=86=92_`hash`?=
Date: Sat, 14 Sep 2024 22:40:30 +0000
Message-ID: <341924.patch.3477b6f431d3@nixpkgs.nixlore.dev>
In-Reply-To: <341924@nixpkgs.nixlore.dev>
References: <341924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341924/commits/3477b6f431d31081fab8ee1804d7ed0ea6aad7aa
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-profiler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-profiler/package.nix b/pkgs/by-name/ca/cargo-profiler/package.nix
index 63b6aa567d89..d8e4def6b756 100644
--- a/pkgs/by-name/ca/cargo-profiler/package.nix
+++ b/pkgs/by-name/ca/cargo-profiler/package.nix
@@ -10,7 +10,7 @@ let
   # Version-specific variables
   version = "0.2.0";
   rev = "0a8ab772fd5c0f1579e4847c5d05aa443ffa2bc8";
-  sha256 = "sha256-ZRAbvSMrPtgaWy9RwlykQ3iiPxHCMh/tS5p67/4XqqA=";
+  hash = "sha256-ZRAbvSMrPtgaWy9RwlykQ3iiPxHCMh/tS5p67/4XqqA=";
   cargoHash = "sha256-qt3S6ZcLEP9ZQoP5+kSQdmBlxdMgGUqLszdU7JkFNVI=";
 
   inherit (rustPlatform) buildRustPackage;
@@ -18,7 +18,7 @@ in buildRustPackage rec {
   inherit pname version;
 
   src = fetchFromGitHub {
-    inherit owner rev sha256;
+    inherit owner rev hash;
     repo = pname;
   };
 
