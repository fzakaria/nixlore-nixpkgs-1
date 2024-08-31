From: "jh-devv" <jesper.halenius@jh-devv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] stardrop: edit description
Date: Sat, 31 Aug 2024 17:57:06 +0000
Message-ID: <338661.patch.ff29f5c23818@nixpkgs.nixlore.dev>
In-Reply-To: <338661@nixpkgs.nixlore.dev>
References: <338661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338661/commits/ff29f5c23818131d0cd7432d0c6871055c3d70a4
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 pkgs/by-name/st/stardrop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stardrop/package.nix b/pkgs/by-name/st/stardrop/package.nix
index e02c3c230692..3f8b45e30e80 100644
--- a/pkgs/by-name/st/stardrop/package.nix
+++ b/pkgs/by-name/st/stardrop/package.nix
@@ -57,7 +57,7 @@ let
   };
 
   meta = {
-    description = "Stardrop is an open-source, cross-platform mod manager for the game Stardew Valley";
+    description = "Open-source, cross-platform mod manager for the game Stardew Valley";
     homepage = "https://github.com/Floogen/Stardrop";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ jh-devv ];
