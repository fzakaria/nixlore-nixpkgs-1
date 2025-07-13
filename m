From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.tboby.cwtools-vscode: 0.10.25 -> 0.10.26
Date: Sun, 13 Jul 2025 21:11:00 +0000
Message-ID: <424917.patch.dd04ec154f8c@nixpkgs.nixlore.dev>
In-Reply-To: <424917@nixpkgs.nixlore.dev>
References: <424917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424917/commits/dd04ec154f8cf901207650da9cc75126d461ce63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/tboby.cwtools-vscode/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/tboby.cwtools-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/tboby.cwtools-vscode/default.nix
index a8b86799c554..9d06557b795a 100644
--- a/pkgs/applications/editors/vscode/extensions/tboby.cwtools-vscode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/tboby.cwtools-vscode/default.nix
@@ -6,8 +6,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "cwtools-vscode";
     publisher = "tboby";
-    version = "0.10.25";
-    hash = "sha256-TcnS4Cwn+V9hwScpLgUK5u8Jfm89EBv+koUOi1bB0DM=";
+    version = "0.10.26";
+    hash = "sha256-1ZfmcF87LyRxCbQvVX21m1yFu+7QeDCofKXEHj5W8DA=";
   };
   meta = {
     description = "Paradox Language Features for Visual Studio Code";
