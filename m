From: "Ivan Popovych" <ivan@ipvych.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dualsensectl: set meta.mainProgram
Date: Wed, 29 Nov 2023 19:42:14 +0000
Message-ID: <271014.patch.b35b2b0d2623@nixpkgs.nixlore.dev>
In-Reply-To: <271014@nixpkgs.nixlore.dev>
References: <271014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271014/commits/b35b2b0d26230adefcefdba5829289781db9cf50
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7b541688eb73363ac5cff1c53ed02bbabb7c125b)
---
 pkgs/tools/games/dualsensectl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/games/dualsensectl/default.nix b/pkgs/tools/games/dualsensectl/default.nix
index cb17ba25d7f8..24c2c2940a7a 100644
--- a/pkgs/tools/games/dualsensectl/default.nix
+++ b/pkgs/tools/games/dualsensectl/default.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
     description = "Linux tool for controlling PS5 DualSense controller";
     homepage = "https://github.com/nowrep/dualsensectl";
     license = licenses.gpl2Only;
+    mainProgram = "dualsensectl";
     maintainers = with maintainers; [ azuwis ];
     platforms = platforms.linux;
   };
