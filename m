From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.nhoizey.gremlins: init at 0.26.0
Date: Thu, 30 Jan 2025 21:52:38 +0000
Message-ID: <378131.patch.1817ed2e8e73@nixpkgs.nixlore.dev>
In-Reply-To: <378131@nixpkgs.nixlore.dev>
References: <378131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378131/commits/1817ed2e8e7382a1c2dac1655ae72e3611cc38ea
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 .../editors/vscode/extensions/default.nix       | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index f760cf14bc70..fee7053ca574 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3752,6 +3752,23 @@ let
         };
       };
 
+      nhoizey.gremlins = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "gremlins";
+          publisher = "nhoizey";
+          version = "0.26.0";
+          hash = "sha256-ML04SccSOrj5qY0HHJ5jiNbWkPElU1+zZNSX2i1K2uk=";
+        };
+        meta = {
+          changelog = "https://marketplace.visualstudio.com/items/nhoizey.gremlins/changelog";
+          description = "Reveals some characters that can be harmful because they are invisible or looking like legitimate ones";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=nhoizey.gremlins";
+          homepage = "https://github.com/nhoizey/vscode-gremlins";
+          license = lib.licenses.mit;
+          maintainers = [ lib.maintainers.theobori ];
+        };
+      };
+
       nimlang.nimlang = callPackage ./nimlang.nimlang { };
 
       njpwerner.autodocstring = buildVscodeMarketplaceExtension {
