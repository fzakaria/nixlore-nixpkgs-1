From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] gitbutler-ui, gitbutler: Define meta.sourceProvenance in a list
Date: Sun, 18 Feb 2024 05:35:18 +0000
Message-ID: <289664.patch.470c08e3241f@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664/commits/470c08e3241f48ec212f3b9c3bd4be9430631cf8
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitbutler-ui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitbutler-ui/package.nix b/pkgs/by-name/gi/gitbutler-ui/package.nix
index 9dce2bce30da..5e28a6b2ec7f 100644
--- a/pkgs/by-name/gi/gitbutler-ui/package.nix
+++ b/pkgs/by-name/gi/gitbutler-ui/package.nix
@@ -63,6 +63,6 @@ mkYarnPackage rec {
     };
     maintainers = with lib.maintainers; [ hacker1024 ];
     platforms = with lib.platforms; all;
-    sourceProvenance = lib.sourceTypes.fromSource;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
   };
 }
