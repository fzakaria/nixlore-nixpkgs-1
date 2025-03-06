From: "pompydev" <pompydev@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-python.python: 2025.1.2025022501 -> 2025.2.0
Date: Thu, 06 Mar 2025 00:35:56 +0000
Message-ID: <387455.patch.e9d2cb8925f2@nixpkgs.nixlore.dev>
In-Reply-To: <387455@nixpkgs.nixlore.dev>
References: <387455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387455/commits/e9d2cb8925f2a1c44856c61038de9de151ae9ef9
X-GitHub-Login: developomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/ms-python.python/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
index 4c481fc43e24..29dffb98b0a7 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
@@ -21,8 +21,8 @@ vscode-utils.buildVscodeMarketplaceExtension rec {
   mktplcRef = {
     name = "python";
     publisher = "ms-python";
-    version = "2025.1.2025022501";
-    hash = "sha256-hPVT86Uvok4BAKbbB6FhjWxQoEY/TWVKCliEn/+QNWY=";
+    version = "2025.2.0";
+    hash = "sha256-bq6xcNTzGsnoAcwjn4yyCVN7n4kXOPULHu0V2Vgzu68=";
   };
 
   buildInputs = [ icu ];
