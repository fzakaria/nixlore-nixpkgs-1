From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.mgt19937.typst-preview: 0.11.7 -> 0.11.14
Date: Sun, 07 Jul 2024 17:10:07 +0000
Message-ID: <325315.patch.81a14b3c49a2@nixpkgs.nixlore.dev>
In-Reply-To: <325315@nixpkgs.nixlore.dev>
References: <325315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325315/commits/81a14b3c49a23f5d081827eb2bdfd7973db45801
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/mgt19937.typst-preview/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/mgt19937.typst-preview/default.nix b/pkgs/applications/editors/vscode/extensions/mgt19937.typst-preview/default.nix
index c3319e375d09..ab63d4cfbe86 100644
--- a/pkgs/applications/editors/vscode/extensions/mgt19937.typst-preview/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/mgt19937.typst-preview/default.nix
@@ -12,8 +12,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "typst-preview";
     publisher = "mgt19937";
-    version = "0.11.7";
-    hash = "sha256-70dVGoSBDKCtvn7xiC/gAh4OQ8nNDiI/M900r2zlOfU=";
+    version = "0.11.14";
+    hash = "sha256-vsjvALtLhxhtOMvkATj8uYdieyIZ6d9OqfcN053RqsY=";
   };
 
   buildInputs = [ typst-preview ];
