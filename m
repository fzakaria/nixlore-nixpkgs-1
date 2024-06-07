From: "0x61nas" <anas.elgarhy.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lrcget: add maintainer Scrumplex
Date: Fri, 07 Jun 2024 19:02:07 +0000
Message-ID: <318068.patch.7e0499d43b69@nixpkgs.nixlore.dev>
In-Reply-To: <318068@nixpkgs.nixlore.dev>
References: <318068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318068/commits/7e0499d43b6992bea4340b818a06127ef91fc59e
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scrumplex has volunteered to be a co-maintainer in https://github.com/NixOS/nixpkgs/pull/318068#issuecomment-2268520944
---
 pkgs/by-name/lr/lrcget/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
index a6b0f90f51cc..40da20efbcce 100644
--- a/pkgs/by-name/lr/lrcget/package.nix
+++ b/pkgs/by-name/lr/lrcget/package.nix
@@ -108,7 +108,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/tranxuanthang/lrcget";
     changelog = "https://github.com/tranxuanthang/lrcget/releases/tag/${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ anas ];
+    maintainers = with lib.maintainers; [
+      anas
+      Scrumplex
+    ];
     mainProgram = "lrcget";
     platforms = with lib.platforms; unix ++ windows;
   };
