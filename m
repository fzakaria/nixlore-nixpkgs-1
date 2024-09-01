From: "Tristan F." <LeoDog896@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vscode-extensions.gracefulpotato.gruvbox-ish: init at 0.5.18
Date: Sun, 01 Sep 2024 03:58:03 +0000
Message-ID: <338736.patch.a22f3090b2c1@nixpkgs.nixlore.dev>
In-Reply-To: <338736@nixpkgs.nixlore.dev>
References: <338736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338736/commits/a22f3090b2c1f45615aeb77adc88c7aa3ff314f0
X-GitHub-Login: tristan-f-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix       | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 0b1dd812c29a..c3a49d2ac6ae 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2163,6 +2163,23 @@ let
         };
       };
 
+      gracefulpotato.gruvbox-ish = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "gruvbox-ish";
+          publisher = "GracefulPotato";
+          version = "0.5.18";
+          hash = "sha256-cV8Waun91SF5hdCIA+CSDkkaqBuT7qyEdvtA6GGdkrk=";
+        };
+        meta = {
+          changelog = "https://marketplace.visualstudio.com/items/GracefulPotato.gruvbox-ish/changelog";
+          description = "Gruvbox-like theme";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=GracefulPotato.gruvbox-ish";
+          homepage = "https://github.com/graceful-potato/gruvbox-ish";
+          license = lib.licenses.unfree;
+          maintainers = [ lib.maintainers.leodog896 ];
+        };
+      };
+
       grapecity.gc-excelviewer = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "gc-excelviewer";
