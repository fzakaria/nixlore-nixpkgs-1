From: "Felix Kimmel" <91203390+TheRobot2105@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vscode-extensions.platformio.platformio-vscode-ide: init at 3.3.4
Date: Thu, 30 Jan 2025 22:04:55 +0000
Message-ID: <378133.patch.c34a59a99bd9@nixpkgs.nixlore.dev>
In-Reply-To: <378133@nixpkgs.nixlore.dev>
References: <378133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378133/commits/c34a59a99bd969e6fa342d5314918d9110668373
X-GitHub-Login: TheRobot2105
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 88bef80820fe..e776a5e32cf6 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4039,7 +4039,7 @@ let
         };
       };
 
-      platformio.platformio-vscode-ide = callPackage ./platformio.platformio-vscode-ide {};
+      platformio.platformio-vscode-ide = callPackage ./platformio.platformio-vscode-ide { };
 
       pollywoggames.pico8-ls = buildVscodeMarketplaceExtension {
         mktplcRef = {
