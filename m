From: "ReecerTV" <r3769.tv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/58] vscode-extensions.tauri-apps.tauri-vscode: init at 0.2.9
Date: Sat, 12 Oct 2024 17:24:16 +0000
Message-ID: <348119.patch.6b66d5b4dd91@nixpkgs.nixlore.dev>
In-Reply-To: <348119@nixpkgs.nixlore.dev>
References: <348119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348119/commits/6b66d5b4dd91be7c3d31f836c606eb73e62f7700
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix         | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 3f83b004c8c6..61743800f08b 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4684,6 +4684,21 @@ let
         };
       };
 
+      tauri-apps.tauri-vscode = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "tauri-vscode";
+          publisher = "tauri-apps";
+          version = "0.2.9";
+          hash = "sha256-ySfsmKAReKTLl6lHax2fnPu9paQ2pBSEMUoeGtGJelA=";
+        };
+        meta = {
+          description = "Enhances the experience of Tauri apps development";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=tauri-apps.tauri-vscode";
+          homepage = "https://github.com/tauri-apps/tauri-vscode";
+          license = lib.licenses.mit;
+        };
+      };
+
       teabyii.ayu = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "ayu";
