From: "Benedikt Hiemer" <ben.email@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.42crunch.vscode-openapi: update license gpl3 -> agpl3Only
Date: Sat, 05 Apr 2025 21:00:36 +0000
Message-ID: <396424.patch.ccd541790593@nixpkgs.nixlore.dev>
In-Reply-To: <396424@nixpkgs.nixlore.dev>
References: <396424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396424/commits/ccd541790593c392cdc1e3c65381ceffee492886
X-GitHub-Login: benhiemer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set license as in https://github.com/42Crunch/vscode-openapi/blob/v4.33.1/LICENSE.txt
---
 pkgs/applications/editors/vscode/extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index ef6a6551a923..94b89da4dfba 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -98,7 +98,7 @@ let
           description = "Visual Studio Code extension with rich support for the OpenAPI Specification (OAS)";
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=42Crunch.vscode-openapi";
           homepage = "https://github.com/42Crunch/vscode-openapi";
-          license = lib.licenses.gpl3;
+          license = lib.licenses.agpl3Only;
           maintainers = [ lib.maintainers.benhiemer ];
         };
       };
