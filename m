From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitbutler: fix build
Date: Thu, 10 Apr 2025 09:21:54 +0000
Message-ID: <397630.patch.cc0562d0f37d@nixpkgs.nixlore.dev>
In-Reply-To: <397630@nixpkgs.nixlore.dev>
References: <397630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397630/commits/cc0562d0f37dc76bb4bc3ec7357366c4ab835ce1
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitbutler/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index ba45fa023374..9c769a02baab 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage rec {
     owner = "gitbutlerapp";
     repo = "gitbutler";
     tag = "release/${version}";
-    hash = "sha256-GBQNk31rgNgAntur5DjmG4CKWvwvbpfaT2T6H7XMHQ0=";
+    hash = "sha256-4idp8Og+fSHAR9Wpplo9sdcM2RN0NNpdKc85de177/8=";
   };
 
   # Let Tauri know what version we're building
@@ -60,11 +60,11 @@ rustPlatform.buildRustPackage rec {
   '';
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-nKBCoKqq93fV3O4imX3sHYj5QnycIWDKvYyOB7Daeo8=";
+  cargoHash = "sha256-HbVsYhUm5U19GV8L1b49HrsM9L3v9DU1RwmFKGgyOp0=";
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit pname version src;
-    hash = "sha256-ogCr2gzxox6UkFgaWTgZaEba5l++nzvuZa0NeRexnko=";
+    hash = "sha256-R3GU2CnS1s1au90Dap76XpgyiRL0X+PkXjMc+Xz866s=";
   };
 
   nativeBuildInputs = [
