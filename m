From: "GY" <20533356+importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mindustry: add .desktop category
Date: Wed, 08 May 2024 23:49:42 +0000
Message-ID: <310231.patch.a86a637ffcf6@nixpkgs.nixlore.dev>
In-Reply-To: <310231@nixpkgs.nixlore.dev>
References: <310231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310231/commits/a86a637ffcf6c3318d1c9f6f1b3c88e82f264838
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mindustry/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
index 0562ff40ac2d..906c6de2795b 100644
--- a/pkgs/games/mindustry/default.nix
+++ b/pkgs/games/mindustry/default.nix
@@ -98,6 +98,7 @@ let
     desktopName = "Mindustry";
     exec = "mindustry";
     icon = "mindustry";
+    categories = [ "Game" ];
   };
 
   cleanupMindustrySrc = ''
