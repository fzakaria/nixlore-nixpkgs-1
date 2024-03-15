From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] git-remote-hg.meta.maintainers: drop myself
Date: Fri, 15 Mar 2024 21:11:21 +0000
Message-ID: <296257.patch.1d70e47b9859@nixpkgs.nixlore.dev>
In-Reply-To: <296257@nixpkgs.nixlore.dev>
References: <296257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296257/commits/1d70e47b9859ccf45fda2ebdd93f892262b51789
X-GitHub-Login: becknik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use git-cinnabar now.

(cherry picked from commit 873a4ad363df2dca599cec5838e35c01c0419b8c)
---
 pkgs/applications/version-management/git-remote-hg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-remote-hg/default.nix b/pkgs/applications/version-management/git-remote-hg/default.nix
index b76f7515eba6..57741a076385 100644
--- a/pkgs/applications/version-management/git-remote-hg/default.nix
+++ b/pkgs/applications/version-management/git-remote-hg/default.nix
@@ -26,7 +26,7 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/mnauw/git-remote-hg";
     description = "Semi-official Mercurial bridge from Git project";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ qyliss ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.unix;
   };
 }
