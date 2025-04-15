From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.philhindle.errorlens: init 1.1.3
Date: Tue, 15 Apr 2025 13:16:05 +0000
Message-ID: <398859.patch.774774651e02@nixpkgs.nixlore.dev>
In-Reply-To: <398859@nixpkgs.nixlore.dev>
References: <398859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398859/commits/774774651e02082b5144ac80b8d4482f9ffbb4a7
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://marketplace.visualstudio.com/items?itemName=PhilHindle.errorlens
---
 .../editors/vscode/extensions/default.nix       | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index b616f280edfd..c8b8ef2cd8fd 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3909,6 +3909,23 @@ let
 
       oops418.nix-env-picker = callPackage ./oops418.nix-env-picker { };
 
+      philhindle.errorlens = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          publisher = "PhilHindle";
+          name = "errorlens";
+          version = "1.1.3";
+          hash = "sha256-kMbet43DvTGIui7fcP8amCVzS0C/KY9VBVlZ+MlTxyM=";
+        };
+        meta = {
+          changelog = "https://github.com/phindle/error-lens/blob/master/CHANGELOG.md";
+          description = "VSCode extension for improving highlighting of errors, warnings and other language diagnostics";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=PhilHindle.errorlens";
+          homepage = "https://github.com/phindle/error-lens";
+          license = lib.licenses.mit;
+          maintainers = [ ];
+        };
+      };
+
       phind.phind = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "phind";
