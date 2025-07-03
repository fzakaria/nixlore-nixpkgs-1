From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-repo-updater: Add myself to maintainers
Date: Thu, 03 Jul 2025 15:35:40 +0000
Message-ID: <422126.patch.5b6b23cae1e5@nixpkgs.nixlore.dev>
In-Reply-To: <422126@nixpkgs.nixlore.dev>
References: <422126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422126/commits/5b6b23cae1e5f1d042cbfd7136abde4384c327ae
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-repo-updater/default.nix          | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-repo-updater/default.nix b/pkgs/applications/version-management/git-repo-updater/default.nix
index 21dda61f757d..a5bfb4b845e4 100644
--- a/pkgs/applications/version-management/git-repo-updater/default.nix
+++ b/pkgs/applications/version-management/git-repo-updater/default.nix
@@ -30,7 +30,10 @@ buildPythonApplication rec {
     description = "Easily update multiple Git repositories at once";
     homepage = "https://github.com/earwig/git-repo-updater";
     license = licenses.mit;
-    maintainers = with maintainers; [ bdesham ];
+    maintainers = with maintainers; [
+      bdesham
+      artturin
+    ];
     mainProgram = "gitup";
   };
 }
