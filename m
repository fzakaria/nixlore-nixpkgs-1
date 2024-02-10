From: "James Hawley" <developer@jrhawley.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.quarto.quarto: init at v1.110.1
Date: Sat, 10 Feb 2024 21:11:44 +0000
Message-ID: <287871.patch.6678c92523fb@nixpkgs.nixlore.dev>
In-Reply-To: <287871@nixpkgs.nixlore.dev>
References: <287871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287871/commits/6678c92523fb7df230c12dc1567b4bf567f928ac
X-GitHub-Login: jrhawley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix         | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 508efc3d6edf..f6961ebf51c1 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3007,6 +3007,21 @@ let
         };
       };
 
+      quarto.quarto = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "quarto";
+          publisher = "quarto";
+          version = "1.110.1";
+          sha256 = "sha256-9k0ynU7dFc64LTND50R5C98qGkdek8BzWXZKs0sqRWA=";
+        };
+        meta = {
+          description = "Extension for the Quarto scientific and technical publishing system.";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=quarto.quarto";
+          homepage = "https://quarto.org/";
+          license = lib.licenses.agpl3;
+        };
+      };
+
       quicktype.quicktype = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "quicktype";
