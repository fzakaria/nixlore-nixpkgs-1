From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.andrew-butson.vscode-openai: init 1.6.17
Date: Tue, 15 Apr 2025 13:27:47 +0000
Message-ID: <398861.patch.df0b7a3a070f@nixpkgs.nixlore.dev>
In-Reply-To: <398861@nixpkgs.nixlore.dev>
References: <398861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398861/commits/df0b7a3a070fc590f2746563d7d2d0d60849fd5e
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://marketplace.visualstudio.com/items?itemName=AndrewButson.vscode-openai

https://github.com/arbs-io/vscode-openai/releases/tag/1.6.17
---
 .../editors/vscode/extensions/default.nix       | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index b616f280edfd..1a2f503a5b0c 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -255,6 +255,23 @@ let
         };
       };
 
+      andrew-butson.vscode-openai = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          publisher = "AndrewButson";
+          name = "vscode-openai";
+          version = "1.6.17";
+          hash = "sha256-nROvrAO34y9+SVb40+Day9LSKG0eJl0iU8pgQ9CuOko=";
+        };
+        meta = {
+          changelog = "https://github.com/arbs-io/vscode-openai/blob/main/CHANGELOG.md";
+          description = "VSCode extension for OpenAI providing integration with SCM, code editor and chat";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=AndrewButson.vscode-openai";
+          homepage = "https://github.com/arbs-io/vscode-openai";
+          license = lib.licenses.mit;
+          maintainers = [ ];
+        };
+      };
+
       angular.ng-template = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "ng-template";
