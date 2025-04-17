From: "Lu Wang" <rebmit@rebmit.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmlive: 5.5.7-unstable-2025-01-25 -> 5.5.8-unstable-2025-04-06
Date: Thu, 17 Apr 2025 19:22:49 +0000
Message-ID: <399547.patch.c8c153cdfcd9@nixpkgs.nixlore.dev>
In-Reply-To: <399547@nixpkgs.nixlore.dev>
References: <399547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399547/commits/c8c153cdfcd92ccfae1fffbf0cc0053c7ff95a93
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/THMonster/dmlive/compare/79b4d9430fca3ebb86c57ee506989f620ea68a21...b066a637093871de9962e08d4f0ae0b77bd8f1f4
---
 pkgs/by-name/dm/dmlive/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dm/dmlive/package.nix b/pkgs/by-name/dm/dmlive/package.nix
index 68158f7ec19d..c3fbc6542b78 100644
--- a/pkgs/by-name/dm/dmlive/package.nix
+++ b/pkgs/by-name/dm/dmlive/package.nix
@@ -20,17 +20,17 @@ in
 
 rustPlatform.buildRustPackage {
   pname = "dmlive";
-  version = "5.5.7-unstable-2025-01-25";
+  version = "5.5.8-unstable-2025-04-06";
 
   src = fetchFromGitHub {
     owner = "THMonster";
     repo = "dmlive";
-    rev = "79b4d9430fca3ebb86c57ee506989f620ea68a21"; # no tag
-    hash = "sha256-0DDKKd4IZj+3AyVMG4FXjCbvvMg5iDCiF1B6nB8n3lU=";
+    rev = "b066a637093871de9962e08d4f0ae0b77bd8f1f4"; # no tag
+    hash = "sha256-pAsxr6zGCDZ0qysGT1+2+5+WKI2QopGxnZWpfnxk/fI=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-UwKQivYZyXYADbwf4VA1h2y7YzpxefUgDYQG+NaLMwE=";
+  cargoHash = "sha256-GVko8GK5Muha4uqDMgk7VkFoFCVcmk0vM1GUELvSzgM=";
 
   nativeBuildInputs = [
     pkg-config
