From: "Mateus Auler" <mateus@auler.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-worktree-switcher: add mateusauler as co-maintainer
Date: Wed, 11 Dec 2024 14:00:25 +0000
Message-ID: <364236.patch.3ebe0ca44a68@nixpkgs.nixlore.dev>
In-Reply-To: <364236@nixpkgs.nixlore.dev>
References: <364236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364236/commits/3ebe0ca44a6881d8dc2e9c91ce0b4999fdcdcb55
X-GitHub-Login: mateusauler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-worktree-switcher/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-worktree-switcher/package.nix b/pkgs/by-name/gi/git-worktree-switcher/package.nix
index 9c9f64e58c96..27a7274e5c93 100644
--- a/pkgs/by-name/gi/git-worktree-switcher/package.nix
+++ b/pkgs/by-name/gi/git-worktree-switcher/package.nix
@@ -55,6 +55,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     mainProgram = "wt";
-    maintainers = with lib.maintainers; [ jiriks74 ];
+    maintainers = with lib.maintainers; [
+      jiriks74
+      mateusauler
+    ];
   };
 })
