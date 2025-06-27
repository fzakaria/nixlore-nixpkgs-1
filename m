From: "Lu Wang" <rebmit@rebmit.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmlive: 5.5.8-unstable-2025-04-06 -> 5.6.0-unstable-2025-06-21
Date: Fri, 27 Jun 2025 00:58:34 +0000
Message-ID: <420389.patch.dd6e5a497cbf@nixpkgs.nixlore.dev>
In-Reply-To: <420389@nixpkgs.nixlore.dev>
References: <420389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420389/commits/dd6e5a497cbfb886e68dfd3a2ea3bd8603ab51f9
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/THMonster/dmlive/compare/b066a637093871de9962e08d4f0ae0b77bd8f1f4...485eae06737530360c0e6f6415c62791767d595b
---
 pkgs/by-name/dm/dmlive/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dm/dmlive/package.nix b/pkgs/by-name/dm/dmlive/package.nix
index c3fbc6542b78..0db9295a7a29 100644
--- a/pkgs/by-name/dm/dmlive/package.nix
+++ b/pkgs/by-name/dm/dmlive/package.nix
@@ -20,17 +20,17 @@ in
 
 rustPlatform.buildRustPackage {
   pname = "dmlive";
-  version = "5.5.8-unstable-2025-04-06";
+  version = "5.6.0-unstable-2025-06-21";
 
   src = fetchFromGitHub {
     owner = "THMonster";
     repo = "dmlive";
-    rev = "b066a637093871de9962e08d4f0ae0b77bd8f1f4"; # no tag
-    hash = "sha256-pAsxr6zGCDZ0qysGT1+2+5+WKI2QopGxnZWpfnxk/fI=";
+    rev = "485eae06737530360c0e6f6415c62791767d595b"; # no tag
+    hash = "sha256-0JjPZPtAtbxdh0HDycWHEonZggBcoqv5SJUnhKzXNIk=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-GVko8GK5Muha4uqDMgk7VkFoFCVcmk0vM1GUELvSzgM=";
+  cargoHash = "sha256-B1v9m4Nn5wXMbNBlh7+A8zBejJ0tHdqvSXVpRz+wC5g=";
 
   nativeBuildInputs = [
     pkg-config
