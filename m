From: "Diogo" <me@diogodp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.discloud.discloud: update renamed astindev
Date: Sat, 15 Jun 2024 21:38:50 +0000
Message-ID: <320141.patch.d2eb2b4cb09e@nixpkgs.nixlore.dev>
In-Reply-To: <320141@nixpkgs.nixlore.dev>
References: <320141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320141/commits/d2eb2b4cb09e36a66ff58bb1f6088370442b45f2
X-GitHub-Login: diogomdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 2a36d7897879..1d3670702773 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1291,7 +1291,7 @@ let
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=discloud.discloud";
           homepage = "https://github.com/discloud/vscode-discloud";
           license = lib.licenses.asl20;
-          maintainers = [ lib.maintainers.astindev ];
+          maintainers = [ lib.maintainers.diogomdp ];
         };
       };
 
