From: "Timofey K" <timosha1113@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] set platforms unix
Date: Wed, 24 Apr 2024 17:20:51 +0000
Message-ID: <306591.patch.b9f6c334733d@nixpkgs.nixlore.dev>
In-Reply-To: <306591@nixpkgs.nixlore.dev>
References: <306591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306591/commits/b9f6c334733df200b6fac305ad8e11f5e80c21e5
X-GitHub-Login: Onyad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/vitetris/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/vitetris/default.nix b/pkgs/games/vitetris/default.nix
index afdd572badee..67358134e669 100644
--- a/pkgs/games/vitetris/default.nix
+++ b/pkgs/games/vitetris/default.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ siers ];
     mainProgram = "tetris";
+    platforms = lib.platforms.unix;
 
     longDescription = ''
       vitetris is a terminal-based Tetris clone by Victor Nilsson. Gameplay is much
