From: "chn" <chn@chn.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-lfs-transfer: 0.1.0-unstable-2024-10-07 -> 0.1.0-unstable-2025-05-05
Date: Sun, 11 May 2025 01:59:45 +0000
Message-ID: <406035.patch.e2d046f676ce@nixpkgs.nixlore.dev>
In-Reply-To: <406035@nixpkgs.nixlore.dev>
References: <406035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406035/commits/e2d046f676ceaf4f447ef4a4e6ef71b8b192c525
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/gi/git-lfs-transfer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/git-lfs-transfer/package.nix b/pkgs/by-name/gi/git-lfs-transfer/package.nix
index 576a2b81f459..9c1612a2618f 100644
--- a/pkgs/by-name/gi/git-lfs-transfer/package.nix
+++ b/pkgs/by-name/gi/git-lfs-transfer/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule {
   pname = "git-lfs-transfer";
-  version = "0.1.0-unstable-2024-10-07";
+  version = "0.1.0-unstable-2025-05-05";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "git-lfs-transfer";
-    rev = "422d24414fe4b803849b3f6fe7c4d8ab1b40803b";
-    hash = "sha256-YsplPW3i4W1RfkWQI1eGXFXb3JofQwKe+9LbjxeL1cM=";
+    rev = "0d51139d5979491e819ba4751235e2ab4b763c6e";
+    hash = "sha256-cufY0CdkTIVHFH3LesAxMDV4KNIqjxFO2m3dLoBNM9U=";
   };
 
-  vendorHash = "sha256-1cGlhLdnU6yTqzcB3J1cq3gawncbtdgkb3LFh2ZmXbM=";
+  vendorHash = "sha256-Uz99CTBr6nOdtducBTRvYcPbtvzMiIWh895uRkRyIGI=";
 
   meta = {
     description = "Server-side implementation of the Git LFS pure-SSH protocol";
