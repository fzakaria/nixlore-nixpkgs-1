From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] azure-cli: add katexochen as maintainer
Date: Fri, 05 Jul 2024 19:53:30 +0000
Message-ID: <324886.patch.91a6b39abb59@nixpkgs.nixlore.dev>
In-Reply-To: <324886@nixpkgs.nixlore.dev>
References: <324886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324886/commits/91a6b39abb591dfe647e0a23e2db87e0820e464a
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
(cherry picked from commit 7c2203aa29e7fb3bcead643673db3209bfdd4936)
---
 pkgs/tools/admin/azure-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/azure-cli/default.nix b/pkgs/tools/admin/azure-cli/default.nix
index 95ffe372d487..fe0fb57f67a0 100644
--- a/pkgs/tools/admin/azure-cli/default.nix
+++ b/pkgs/tools/admin/azure-cli/default.nix
@@ -375,7 +375,7 @@ py.pkgs.toPythonApplication (py.pkgs.buildAzureCliPackage rec {
     sourceProvenance = [ sourceTypes.fromSource ];
     license = licenses.mit;
     mainProgram = "az";
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ katexochen ];
     platforms = platforms.all;
   };
 })
