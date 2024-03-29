From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vscode-extensions.myriad-dreamin.tinymist: init at 0.11.1
Date: Fri, 29 Mar 2024 08:44:39 +0000
Message-ID: <299929.patch.3bb6d54ec318@nixpkgs.nixlore.dev>
In-Reply-To: <299929@nixpkgs.nixlore.dev>
References: <299929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299929/commits/3bb6d54ec31886b70ee7e8871611b131046966d4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 36aae165e6a7..e7b8eb96c328 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3193,10 +3193,10 @@ let
 
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/myriad-dreamin.tinymist/changelog";
-          description = "A VSCode extension for providing a language server for Typst";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=nvarner.typst-lsp";
+          description = "A VSCode extension for providing an integration solution for Typst";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist";
           homepage = "https://github.com/myriad-dreamin/tinymist";
-          license = lib.licenses.mit;
+          license = lib.licenses.asl20;
           maintainers = [ lib.maintainers.drupol ];
         };
       };
