From: "Bojun Ren" <bj.ren.coding@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.gn-mode-from-sources: add rennsax to maintainers
Date: Mon, 16 Sep 2024 09:16:14 +0000
Message-ID: <342253.patch.53944b1be1d3@nixpkgs.nixlore.dev>
In-Reply-To: <342253@nixpkgs.nixlore.dev>
References: <342253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342253/commits/53944b1be1d31f07a06137dbbf032d4cbe755966
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/gn-mode-from-sources/package.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/gn-mode-from-sources/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/gn-mode-from-sources/package.nix
index adae6e51625e..8b554081d1fd 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/gn-mode-from-sources/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/gn-mode-from-sources/package.nix
@@ -22,7 +22,7 @@ melpaBuild {
 
   meta = {
     inherit (gn.meta) homepage license;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ rennsax ];
     description = "Major mode for editing GN files; taken from GN sources";
   };
 }
