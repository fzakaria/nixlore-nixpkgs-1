From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.anweber.vscode-httpyac: 6.16.6 -> 6.16.7
Date: Mon, 31 Mar 2025 00:55:25 +0000
Message-ID: <394754.patch.2e07c7e2f640@nixpkgs.nixlore.dev>
In-Reply-To: <394754@nixpkgs.nixlore.dev>
References: <394754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394754/commits/2e07c7e2f64047feccce7f3625f31e52092a0b0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/anweber.vscode-httpyac/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anweber.vscode-httpyac/default.nix b/pkgs/applications/editors/vscode/extensions/anweber.vscode-httpyac/default.nix
index f508c192214a..7d897a5fd8d1 100644
--- a/pkgs/applications/editors/vscode/extensions/anweber.vscode-httpyac/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anweber.vscode-httpyac/default.nix
@@ -5,14 +5,14 @@
 }:
 
 let
-  version = "6.16.6";
+  version = "6.16.7";
 in
 vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "vscode-httpyac";
     publisher = "anweber";
     inherit version;
-    hash = "sha256-GR1DX6td/a75STpfIU0UtOxpNBWCkyzecEZdDMZTy1M=";
+    hash = "sha256-NAyVsEb3QBgq+cGWF03kjk2bQ8L5mulYYyIhIhjNVMQ=";
   };
 
   buildInputs = [ httpyac ];
