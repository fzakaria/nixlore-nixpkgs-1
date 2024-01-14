From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] Update pkgs/data/icons/kuyen-icon-theme/default.nix
Date: Sun, 14 Jan 2024 06:28:23 +0000
Message-ID: <280874.patch.d8d8aa216f1a@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/d8d8aa216f1a5604dad4d079f8fbe1715ec84b8b
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 pkgs/data/icons/kuyen-icon-theme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/icons/kuyen-icon-theme/default.nix b/pkgs/data/icons/kuyen-icon-theme/default.nix
index 8c3ea9e3c65e..ed10c360b2e1 100644
--- a/pkgs/data/icons/kuyen-icon-theme/default.nix
+++ b/pkgs/data/icons/kuyen-icon-theme/default.nix
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://gitlab.com/froodo_alexis/kuyen-icons";
     changelog = "https://gitlab.com/froodo_alexis/kuyen-icons/-/releases";
     license = licenses.cc-by-nc-sa-30;
-    platforms = platforms.linux;
+    platforms = platforms.all;
     maintainers = with maintainers; [ iamanaws ];
   };
 }
