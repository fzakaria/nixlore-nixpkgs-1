From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] Update pkgs/data/icons/antu-icon-theme/default.nix
Date: Sun, 14 Jan 2024 06:28:22 +0000
Message-ID: <280874.patch.2da939031820@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/2da93903182063fa676a837124e22c33fbc8645e
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 pkgs/data/icons/antu-icon-theme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/icons/antu-icon-theme/default.nix b/pkgs/data/icons/antu-icon-theme/default.nix
index b4b8607667e1..f8110228dfd7 100644
--- a/pkgs/data/icons/antu-icon-theme/default.nix
+++ b/pkgs/data/icons/antu-icon-theme/default.nix
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://gitlab.com/froodo_alexis/Antu-icons";
     changelog = "https://gitlab.com/froodo_alexis/Antu-icons/-/releases";
     license = licenses.cc-by-nc-sa-30;
-    platforms = platforms.linux;
+    platforms = platforms.all;
     maintainers = with maintainers; [ iamanaws ];
   };
 }
