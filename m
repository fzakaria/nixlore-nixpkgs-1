From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] gitbutler-ui, gitbutler: Use license value from lib
Date: Sun, 18 Feb 2024 05:35:29 +0000
Message-ID: <289664.patch.b1770031c64a@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664/commits/b1770031c64a5c462fb9afabd0fc04ef8c0e4ba8
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitbutler-ui/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/gi/gitbutler-ui/package.nix b/pkgs/by-name/gi/gitbutler-ui/package.nix
index 71051e054cb5..bdf3a2e2382f 100644
--- a/pkgs/by-name/gi/gitbutler-ui/package.nix
+++ b/pkgs/by-name/gi/gitbutler-ui/package.nix
@@ -58,12 +58,7 @@ mkYarnPackage rec {
     homepage = "https://gitbutler.com";
     downloadPage = homepage;
     changelog = "https://github.com/gitbutlerapp/gitbutler/releases/tag/release/${version}";
-    license = {
-      fullName = "Functional Source License, Version 1.0, MIT Change License";
-      url = "https://github.com/gitbutlerapp/gitbutler/blob/master/LICENSE.md";
-      free = false;
-      redistributable = true;
-    };
+    license = lib.licenses.fsl-10-mit;
     maintainers = with lib.maintainers; [ hacker1024 ];
     platforms = with lib.platforms; all;
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
