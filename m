From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tandoor-recipes: Use correct commons-clause license attribution
Date: Wed, 21 May 2025 09:04:19 +0000
Message-ID: <409342.patch.6c8bc83bbb5c@nixpkgs.nixlore.dev>
In-Reply-To: <409342@nixpkgs.nixlore.dev>
References: <409342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409342/commits/6c8bc83bbb5cb6d099df55a4b584ab9004fbe044
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the more correct commons-clause license attribution, since
tandoor-recipes has not been open source for up to four years now.
---
 pkgs/by-name/ta/tandoor-recipes/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tandoor-recipes/common.nix b/pkgs/by-name/ta/tandoor-recipes/common.nix
index d840bc808327..e4a20127fd30 100644
--- a/pkgs/by-name/ta/tandoor-recipes/common.nix
+++ b/pkgs/by-name/ta/tandoor-recipes/common.nix
@@ -14,7 +14,7 @@ rec {
   meta = with lib; {
     homepage = "https://tandoor.dev/";
     changelog = "https://github.com/TandoorRecipes/recipes/releases/tag/${version}";
-    license = licenses.agpl3Only;
+    license = licenses.commons-clause;
     maintainers = with maintainers; [ jvanbruegge ];
   };
 }
