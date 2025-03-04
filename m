From: "developomp" <developomp@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-python.python: update hash
Date: Tue, 04 Mar 2025 23:19:07 +0000
Message-ID: <387134.patch.d768a59d262e@nixpkgs.nixlore.dev>
In-Reply-To: <387134@nixpkgs.nixlore.dev>
References: <387134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387134/commits/d768a59d262e382c09f259179dfb86597539d5bb
X-GitHub-Login: developomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/ms-python.python/default.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
index 4c481fc43e24..5c21279d6d3f 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
@@ -22,7 +22,7 @@ vscode-utils.buildVscodeMarketplaceExtension rec {
     name = "python";
     publisher = "ms-python";
     version = "2025.1.2025022501";
-    hash = "sha256-hPVT86Uvok4BAKbbB6FhjWxQoEY/TWVKCliEn/+QNWY=";
+    hash = "sha256-8W7PrttquShiO67Rbbk7ALG8W20dDvt7tvLxZSZtQA8=";
   };
 
   buildInputs = [ icu ];
