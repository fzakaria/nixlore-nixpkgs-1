From: "kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gossip: move hash to last attribute
Date: Tue, 13 Aug 2024 12:14:08 +0000
Message-ID: <334369.patch.c30fa83d3e52@nixpkgs.nixlore.dev>
In-Reply-To: <334369@nixpkgs.nixlore.dev>
References: <334369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334369/commits/c30fa83d3e52490d3d928a64a1c1e6bbbdc36a78
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/go/gossip/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
index 7084a04a5de2..e5588618369e 100644
--- a/pkgs/by-name/go/gossip/package.nix
+++ b/pkgs/by-name/go/gossip/package.nix
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage rec {
   version = "0.11.3";
 
   src = fetchFromGitHub {
-    hash = "sha256-ZDpPoGLcI6ModRq0JEcibHerOrPOA3je1uE5yXsLeeg=";
     owner = "mikedilger";
     repo = "gossip";
     rev = "refs/tags/v${version}";
+    hash = "sha256-ZDpPoGLcI6ModRq0JEcibHerOrPOA3je1uE5yXsLeeg=";
   };
 
   cargoLock = {
