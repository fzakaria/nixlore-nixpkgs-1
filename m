From: "Raroh73" <96078496+Raroh73@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vscode-extensions.editorconfig.editorconfig: 0.16.4 -> 0.17.0
Date: Wed, 12 Feb 2025 20:48:10 +0000
Message-ID: <381542.patch.95e983518663@nixpkgs.nixlore.dev>
In-Reply-To: <381542@nixpkgs.nixlore.dev>
References: <381542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381542/commits/95e983518663c82e8c0488f443cbf9512ebfac12
X-GitHub-Login: Raroh73
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 8081904d1945..41f3bd4987dc 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1649,8 +1649,8 @@ let
         mktplcRef = {
           name = "EditorConfig";
           publisher = "EditorConfig";
-          version = "0.16.4";
-          sha256 = "0fa4h9hk1xq6j3zfxvf483sbb4bd17fjl5cdm3rll7z9kaigdqwg";
+          version = "0.17.0";
+          hash = "sha256-/NW/0KYVF0sCgat21aR/5nbVyoTHpDoqCPz+6zc0HHs=";
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/EditorConfig.EditorConfig/changelog";
