From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.uiua-lang.uiua-vscode: 0.0.27 -> 0.0.37
Date: Wed, 21 Feb 2024 09:57:15 +0000
Message-ID: <290394.patch.ad294ee43a2d@nixpkgs.nixlore.dev>
In-Reply-To: <290394@nixpkgs.nixlore.dev>
References: <290394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290394/commits/ad294ee43a2dbcafe67eb450b6b16bfa36e53fd4
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 0c0df699a4e1..e184d12579ae 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3861,8 +3861,8 @@ let
         mktplcRef = {
           name = "uiua-vscode";
           publisher = "uiua-lang";
-          version = "0.0.27";
-          sha256 = "sha256-wEY1FZjgiQJ7VrJGZX0SgZqz/14v//jxgrqdafLjIfM=";
+          version = "0.0.37";
+          sha256 = "sha256-8NzADN/1PSMEienM/v0Tf51ZOCECWwCYDXiL+jQGTtc=";
         };
         meta = {
           description = "VSCode language extension for Uiua";
