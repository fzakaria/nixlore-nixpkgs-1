From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.nimlang.nimlang: 1.6.0 -> 1.8.0
Date: Mon, 05 May 2025 20:31:52 +0000
Message-ID: <404482.patch.aa6f7c44cc0e@nixpkgs.nixlore.dev>
In-Reply-To: <404482@nixpkgs.nixlore.dev>
References: <404482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404482/commits/aa6f7c44cc0e497735031b7bdec092bd962d4975
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/nimlang.nimlang/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/nimlang.nimlang/default.nix b/pkgs/applications/editors/vscode/extensions/nimlang.nimlang/default.nix
index 8eeedfafb8ac..047ad2b6d036 100644
--- a/pkgs/applications/editors/vscode/extensions/nimlang.nimlang/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/nimlang.nimlang/default.nix
@@ -4,8 +4,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "nimlang";
     publisher = "nimlang";
-    version = "1.6.0";
-    hash = "sha256-tMMD1UfmfG+q+qWUpcxfwVSRGO+rpFF7hhWepuFTrdA=";
+    version = "1.8.0";
+    hash = "sha256-5GwCKDG8DJnen0zDJYeFuqhyitPyORRPsB+DvbzAivw=";
   };
   meta = {
     description = "Nim language support for VS Code";
