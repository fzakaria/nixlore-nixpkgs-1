From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tandoor-recipes: add changelog to meta
Date: Wed, 08 Jan 2025 06:21:42 +0000
Message-ID: <372040.patch.49fd995d973e@nixpkgs.nixlore.dev>
In-Reply-To: <372040@nixpkgs.nixlore.dev>
References: <372040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372040/commits/49fd995d973e48be07df913575e846efc8a1d81b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tandoor-recipes/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/tandoor-recipes/common.nix b/pkgs/applications/misc/tandoor-recipes/common.nix
index e1a96acb3dd3..4c9f11357220 100644
--- a/pkgs/applications/misc/tandoor-recipes/common.nix
+++ b/pkgs/applications/misc/tandoor-recipes/common.nix
@@ -13,6 +13,7 @@ rec {
 
   meta = with lib; {
     homepage = "https://tandoor.dev/";
+    changelog = "https://github.com/TandoorRecipes/recipes/releases/tag/${version}";
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ jvanbruegge ];
   };
