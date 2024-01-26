From: "omar" <omaraziz.dev@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chore: update derivation hash
Date: Fri, 26 Jan 2024 10:07:14 +0000
Message-ID: <283962.patch.3b87a27d9cac@nixpkgs.nixlore.dev>
In-Reply-To: <283962@nixpkgs.nixlore.dev>
References: <283962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283962/commits/3b87a27d9cacbae4f33804382e6ae0dde838aa86
X-GitHub-Login: o-az
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/biome/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/biome/default.nix b/pkgs/development/tools/biome/default.nix
index f9b7eacb14d0..808466d8bc79 100644
--- a/pkgs/development/tools/biome/default.nix
+++ b/pkgs/development/tools/biome/default.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage rec {
     owner = "biomejs";
     repo = "biome";
     rev = "cli/v${version}";
-    hash = "sha256-0xLpZIqBaM4hTWsJzkVZMuDySFSXCLpQm/maCaXDJQo=";
+    hash = "sha256-70LHsmS01ssD4yCbHfBouV+NyhMIlBbX0jcHFu8aLMw=";
   };
 
   cargoHash = "sha256-wf6X6aY1O9EABQ6sDNAb3XsVrC0lgUtpgoieiPZ7r3k=";
