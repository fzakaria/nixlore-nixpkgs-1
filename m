From: "uncenter" <47499684+uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] vscode-extensions.github.vscode-github-actions: 0.26.2 -> 0.26.3
Date: Mon, 27 May 2024 02:19:29 +0000
Message-ID: <314981.patch.fe580e7bfd47@nixpkgs.nixlore.dev>
In-Reply-To: <314981@nixpkgs.nixlore.dev>
References: <314981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314981/commits/fe580e7bfd47dabe2e982d847d8a99efc3ff6fa9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index dcf7ced051e6..4b2d7f307654 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2071,8 +2071,8 @@ let
         mktplcRef = {
           name = "vscode-github-actions";
           publisher = "github";
-          version = "0.26.2";
-          hash = "sha256-sEc6Fbn4XpK8vNK32R4fjnx/R+1xYOwcuhKlo7sPd5o=";
+          version = "0.26.3";
+          hash = "sha256-tHUpYK6RmLl1s1J+N5sd9gyxTJSNGT1Md/CqapXs5J4=";
         };
         meta = {
           description = "Visual Studio Code extension for GitHub Actions workflows and runs for github.com hosted repositories";
