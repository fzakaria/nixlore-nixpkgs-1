From: "kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gossip: use tag directly
Date: Tue, 13 Aug 2024 12:14:07 +0000
Message-ID: <334369.patch.30fbb925195b@nixpkgs.nixlore.dev>
In-Reply-To: <334369@nixpkgs.nixlore.dev>
References: <334369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334369/commits/30fbb925195b69176e5abf296344389b80192d26
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Moritz Sanft <58110325+msanft@users.noreply.github.com>
---
 pkgs/by-name/go/gossip/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
index 708aee7bbae1..7084a04a5de2 100644
--- a/pkgs/by-name/go/gossip/package.nix
+++ b/pkgs/by-name/go/gossip/package.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-ZDpPoGLcI6ModRq0JEcibHerOrPOA3je1uE5yXsLeeg=";
     owner = "mikedilger";
     repo = "gossip";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
   };
 
   cargoLock = {
