From: "Daniel Britten" <daniel.britten@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lean4: add danielbritten as maintainer
Date: Mon, 12 Aug 2024 10:58:16 +0000
Message-ID: <334111.patch.65c96d3de5c1@nixpkgs.nixlore.dev>
In-Reply-To: <334111@nixpkgs.nixlore.dev>
References: <334111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334111/commits/65c96d3de5c1404027843256753610e5141c6c23
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/lean4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/lean4/default.nix b/pkgs/applications/science/logic/lean4/default.nix
index 81be0baf5cde..3e5398e2b784 100644
--- a/pkgs/applications/science/logic/lean4/default.nix
+++ b/pkgs/applications/science/logic/lean4/default.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/leanprover/lean4/blob/${finalAttrs.src.rev}/RELEASES.md";
     license = licenses.asl20;
     platforms = platforms.all;
-    maintainers = [ ];
+    maintainers = with maintainers; [ danielbritten ];
     mainProgram = "lean";
   };
 })
