From: "Victor Mignot" <root@victormignot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vscode-extensions.jebbs.plantuml: Drop victormignot as maintainer
Date: Sat, 06 Jul 2024 19:16:23 +0000
Message-ID: <325101.patch.c18d4104dc5f@nixpkgs.nixlore.dev>
In-Reply-To: <325101@nixpkgs.nixlore.dev>
References: <325101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325101/commits/c18d4104dc5fe037f23a829ba11b3224ee9419c0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/jebbs.plantuml/default.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/jebbs.plantuml/default.nix b/pkgs/applications/editors/vscode/extensions/jebbs.plantuml/default.nix
index eb6b5ab49626..8abf052323b2 100644
--- a/pkgs/applications/editors/vscode/extensions/jebbs.plantuml/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/jebbs.plantuml/default.nix
@@ -28,6 +28,6 @@ vscode-utils.buildVscodeMarketplaceExtension {
     homepage = "https://github.com/qjebbs/vscode-plantuml";
     changelog = "https://marketplace.visualstudio.com/items/jebbs.plantuml/changelog";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.victormignot ];
+    maintainers = [ ];
   };
 }
