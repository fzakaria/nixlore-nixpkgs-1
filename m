From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neohtop: 1.1.2 -> 1.2.0
Date: Wed, 04 Jun 2025 17:43:01 +0000
Message-ID: <413991.patch.bd4ae3282774@nixpkgs.nixlore.dev>
In-Reply-To: <413991@nixpkgs.nixlore.dev>
References: <413991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413991/commits/bd4ae3282774a9414b0aae059410ec09b8a7c62c
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Abdenasser/neohtop/releases/tag/v1.2.0
Diff: https://github.com/Abdenasser/neohtop/compare/v1.1.2...v1.2.0
---
 pkgs/by-name/ne/neohtop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/neohtop/package.nix b/pkgs/by-name/ne/neohtop/package.nix
index 4ed54a841699..68de52fa7d01 100644
--- a/pkgs/by-name/ne/neohtop/package.nix
+++ b/pkgs/by-name/ne/neohtop/package.nix
@@ -17,23 +17,23 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "neohtop";
-  version = "1.1.2";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "Abdenasser";
     repo = "neohtop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5hDxMQlDPXf0llu51Hwb/9n0GX0YSvVJUS+RvEiLsnM=";
+    hash = "sha256-a6yHg3LqnVQJPi4+WpsxHjvWC2hZhZZkAFqgOVmfWfg=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-qhAdKLtTQ2iUFc7UNJNeB1Mzbzg/NrGAWrKQTdGiN4Y=";
+    hash = "sha256-t0REXcsy9XIIARiI7lkOc5lO/ZSL50KOUK+SMsXpjdM=";
   };
 
   useFetchCargoVendor = true;
 
-  cargoHash = "sha256-nYBPvfBzRIJdvfuOZnzs+kuSozlkBB/ImqjDYfvNBrA=";
+  cargoHash = "sha256-nFWF1ER3vk1G/MBw8to+lDJAv6HJNobhdPXV0hVERFE=";
 
   cargoRoot = "src-tauri";
 
