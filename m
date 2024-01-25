From: "DataHearth" <dev@antoine-langlois.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fix download page
Date: Thu, 25 Jan 2024 00:51:14 +0000
Message-ID: <283635.patch.229bbabe8917@nixpkgs.nixlore.dev>
In-Reply-To: <283635@nixpkgs.nixlore.dev>
References: <283635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283635/commits/229bbabe89171898f6ed634b30b1ecde1e8f0834
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 6ea63a270009..1cdcb13de27f 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1308,12 +1308,12 @@ let
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/earthly.earthfile-syntax-highlighting/changelog";
           description = "Syntax highlighting for Earthly build Earthfiles.";
-          downloadPage = "https://marketplace.visualstudio.com/items/earthly.earthfile-syntax-highlighting";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=earthly.earthfile-syntax-highlighting";
           homepage = "https://github.com/earthly/earthfile-grammar";
           license = lib.licenses.mpl20;
           maintainers = [ lib.maintainers.DataHearth ];
         };
-      }
+      };
 
       elixir-lsp.vscode-elixir-ls = buildVscodeMarketplaceExtension {
         mktplcRef = {
