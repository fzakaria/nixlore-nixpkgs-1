From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xavs2: limit to x86
Date: Tue, 15 Jul 2025 18:04:55 +0000
Message-ID: <425518.patch.5675a9c1554c@nixpkgs.nixlore.dev>
In-Reply-To: <425518@nixpkgs.nixlore.dev>
References: <425518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425518/commits/5675a9c1554c1006891d61a84f9989dadbea01d6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xavs2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xa/xavs2/package.nix b/pkgs/by-name/xa/xavs2/package.nix
index 594e43a59aec..2b399530ad83 100644
--- a/pkgs/by-name/xa/xavs2/package.nix
+++ b/pkgs/by-name/xa/xavs2/package.nix
@@ -76,6 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "xavs2";
     pkgConfigModules = [ "xavs2" ];
     maintainers = with lib.maintainers; [ jopejoe1 ];
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.x86;
   };
 })
