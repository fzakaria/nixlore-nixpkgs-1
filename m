From: "Tristan F." <leodog896@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vscode-extensions.gracefulpotato.gruvbox-ish
Date: Sun, 01 Sep 2024 03:58:04 +0000
Message-ID: <338736.patch.d9260f2c1bb7@nixpkgs.nixlore.dev>
In-Reply-To: <338736@nixpkgs.nixlore.dev>
References: <338736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338736/commits/d9260f2c1bb7ac3e902595ec3d1cf2c90fead29f
X-GitHub-Login: tristan-f-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c3a49d2ac6ae..e5e259765cce 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2172,7 +2172,7 @@ let
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/GracefulPotato.gruvbox-ish/changelog";
-          description = "Gruvbox-like theme";
+          description = "VSCode extension providing the gruvbox-ish theme, a gruvbox-like theme";
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=GracefulPotato.gruvbox-ish";
           homepage = "https://github.com/graceful-potato/gruvbox-ish";
           license = lib.licenses.unfree;
