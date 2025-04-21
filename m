From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libapparmor: transfer maintenance to team
Date: Mon, 21 Apr 2025 01:03:28 +0000
Message-ID: <400430.patch.1d315c8bb16c@nixpkgs.nixlore.dev>
In-Reply-To: <400430@nixpkgs.nixlore.dev>
References: <400430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400430/commits/1d315c8bb16cdcc8a8334ff0a28d32e63e2dae46
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libapparmor/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libapparmor/package.nix b/pkgs/by-name/li/libapparmor/package.nix
index a9f83c87bef2..500aa9b45d9c 100644
--- a/pkgs/by-name/li/libapparmor/package.nix
+++ b/pkgs/by-name/li/libapparmor/package.nix
@@ -98,11 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2Only
       lgpl21Only
     ];
-    maintainers = with lib.maintainers; [
-      julm
-      thoughtpolice
-      grimmauld
-    ];
+    maintainers = lib.teams.apparmor.members;
     platforms = lib.platforms.linux;
   };
 })
