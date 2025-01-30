From: "Felix Kimmel" <91203390+TheRobot2105@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vscode-extensions.platformio.platformio-vscode-ide: init at 3.3.4
Date: Thu, 30 Jan 2025 22:04:53 +0000
Message-ID: <378133.patch.ba97fd3e7c21@nixpkgs.nixlore.dev>
In-Reply-To: <378133@nixpkgs.nixlore.dev>
References: <378133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378133/commits/ba97fd3e7c2150c64bd8ac0c5185b177fe2c2855
X-GitHub-Login: TheRobot2105
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix       | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 17681f58ce00..f4097a8e7912 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4039,6 +4039,23 @@ let
         };
       };
 
+      platformio.platformio-vscode-ide = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "platformio-ide";
+          publisher = "platformio";
+          version = "3.3.4";
+          hash = "sha256-qfNz4IYjCmCMFLtAkbGTW5xnsVT8iDnFWjrgkmr2Slk=";
+        };
+        meta = {
+          changelog = "https://marketplace.visualstudio.com/items/platformio.platformio-ide/changelog";
+          description = "Open source ecosystem for IoT development in VSCode";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=platformio.platformio-ide";
+          homepage = "https://platformio.org/";
+          license = lib.licenses.asl20;
+          maintainers = [ lib.maintainers.therobot2105 ];
+        };
+      };
+
       pollywoggames.pico8-ls = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "pico8-ls";
