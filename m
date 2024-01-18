From: "Victor Freire" <victor@freire.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.azdavis.millet: add ratsclub maintainer
Date: Thu, 18 Jan 2024 20:10:58 +0000
Message-ID: <281857.patch.c781ed3cb4ca@nixpkgs.nixlore.dev>
In-Reply-To: <281857@nixpkgs.nixlore.dev>
References: <281857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281857/commits/c781ed3cb4caea6ed3feec1f284ca6f7fe2cc479
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index f3c727473d43..23a3126f66f3 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -390,7 +390,7 @@ let
           description = "Standard ML support for VS Code";
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=azdavis.millet";
           license = lib.licenses.mit;
-          maintainers = [ lib.maintainers.smasher164 ];
+          maintainers = with lib.maintainers; [ smasher164 ratsclub ];
         };
       };
 
