From: "Soham S Gumaste" <sgumas2@uic.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shell-gpt: Remove mglolenstine from maintainers
Date: Tue, 22 Apr 2025 11:12:50 +0000
Message-ID: <400812.patch.fdd95cd9425b@nixpkgs.nixlore.dev>
In-Reply-To: <400812@nixpkgs.nixlore.dev>
References: <400812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400812/commits/fdd95cd9425beea873d8b19193dd2def89b89ed0
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shell-gpt/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/sh/shell-gpt/package.nix b/pkgs/by-name/sh/shell-gpt/package.nix
index 87fa28a486ba..3c52c2e43011 100644
--- a/pkgs/by-name/sh/shell-gpt/package.nix
+++ b/pkgs/by-name/sh/shell-gpt/package.nix
@@ -46,10 +46,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/TheR1D/shell_gpt";
     changelog = "https://github.com/TheR1D/shell_gpt/releases/tag/${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [
-      mglolenstine
-      SohamG
-    ];
+    maintainers = with maintainers; [ SohamG ];
     mainProgram = "sgpt";
   };
 }
