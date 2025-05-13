From: "sudoforge" <no-reply@sudoforge.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-bug-migration: add maintainer: sudoforge
Date: Tue, 13 May 2025 03:27:21 +0000
Message-ID: <406645.patch.e0552c6cafda@nixpkgs.nixlore.dev>
In-Reply-To: <406645@nixpkgs.nixlore.dev>
References: <406645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406645/commits/e0552c6cafda5d65aeca6dec97da6f8f88f95ab8
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-bug-migration/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-bug-migration/package.nix b/pkgs/by-name/gi/git-bug-migration/package.nix
index 9bc2f1b30f41..4adcc8293f88 100644
--- a/pkgs/by-name/gi/git-bug-migration/package.nix
+++ b/pkgs/by-name/gi/git-bug-migration/package.nix
@@ -34,7 +34,10 @@ buildGoModule rec {
     description = "Tool for upgrading repositories using git-bug to new versions";
     homepage = "https://github.com/MichaelMure/git-bug-migration";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ DeeUnderscore ];
+    maintainers = with maintainers; [
+      DeeUnderscore
+      sudoforge
+    ];
     mainProgram = "git-bug-migration";
   };
 }
