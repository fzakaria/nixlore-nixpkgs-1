From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.designliquido.designliquido-vscode: init 0.12.24
Date: Tue, 15 Apr 2025 13:35:43 +0000
Message-ID: <398864.patch.cfc9294f9ae3@nixpkgs.nixlore.dev>
In-Reply-To: <398864@nixpkgs.nixlore.dev>
References: <398864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398864/commits/cfc9294f9ae3222a8d76ce6d100172a6926d6bed
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://marketplace.visualstudio.com/items?itemName=designliquido.designliquido-vscode

https://github.com/DesignLiquido/vscode
---
 .../editors/vscode/extensions/default.nix       | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index b616f280edfd..91e18403a384 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1351,6 +1351,23 @@ let
         };
       };
 
+      designliquido.designliquido-vscode = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          publisher = "designliquido";
+          name = "designliquido-vscode";
+          version = "0.12.24";
+          hash = "sha256-MiVRVsyhjjxnyUeqC3sWpL4QGbSyoM53gWoK4C+qdK4=";
+        };
+        meta = {
+          changelog = "https://github.com/DesignLiquido/vscode/blob/principal/CHANGELOG.md";
+          description = "VSCode extension for Delégua, LMHT, FolEs, LinConEs, Portugol dialects (VisuAlg, Portugol Studio, Mapler) and portuguese languages";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=designliquido.designliquido-vscode";
+          homepage = "https://github.com/DesignLiquido/vscode";
+          license = lib.licenses.mit;
+          maintainers = [ ];
+        };
+      };
+
       devsense.composer-php-vscode = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "composer-php-vscode";
