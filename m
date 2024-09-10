From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.jnoortheen.nix-ide: adopt by eclairevoyant
Date: Tue, 10 Sep 2024 04:14:42 +0000
Message-ID: <340929.patch.7e8bcfe7dd6e@nixpkgs.nixlore.dev>
In-Reply-To: <340929@nixpkgs.nixlore.dev>
References: <340929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340929/commits/7e8bcfe7dd6ec9091e8984dc665a8ca8bcc9e775
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index b76efb103edb..adbf71d7d251 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2647,7 +2647,7 @@ let
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=jnoortheen.nix-ide";
           homepage = "https://github.com/jnoortheen/vscode-nix-ide";
           license = lib.licenses.mit;
-          maintainers = [ ];
+          maintainers = with lib.maintainers; [ eclairevoyant ];
         };
       };
 
