From: "360ied" <19516527+360ied@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] checkpoint
Date: Tue, 01 Oct 2024 18:46:50 +0000
Message-ID: <345753.patch.4cd3a1b6845d@nixpkgs.nixlore.dev>
In-Reply-To: <345753@nixpkgs.nixlore.dev>
References: <345753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345753/commits/4cd3a1b6845dbf5e8e2720e4362cb866e761985e
X-GitHub-Login: 360ied
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/classicube/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
index cee0656943a5..e17c8bffd336 100644
--- a/pkgs/games/classicube/default.nix
+++ b/pkgs/games/classicube/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     ./font-location.patch
     # For some reason, the Makefile doesn't link
     # with libcurl and openal when ClassiCube requires them.
-    # ./fix-linking.patch
+    ./fix-linking.patch
   ];
 
   font_path = "${liberation_ttf}/share/fonts/truetype";
