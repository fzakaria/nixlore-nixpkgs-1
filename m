From: "Dmitry Marakasov" <amdmi3@amdmi3.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] gnome.sushi: use actual upstream url as homepage
Date: Wed, 02 Oct 2024 14:12:35 +0000
Message-ID: <345933.patch.b768cf74944b@nixpkgs.nixlore.dev>
In-Reply-To: <345933@nixpkgs.nixlore.dev>
References: <345933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345933/commits/b768cf74944b22ae798c0c2552f2eee6c431a417
X-GitHub-Login: BlankParticle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9f3c106bf1beeed3b5cffd8530a35e3fb8d63019)
---
 pkgs/desktops/gnome/core/sushi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/core/sushi/default.nix b/pkgs/desktops/gnome/core/sushi/default.nix
index c6165869a34e..d0007a8492ed 100644
--- a/pkgs/desktops/gnome/core/sushi/default.nix
+++ b/pkgs/desktops/gnome/core/sushi/default.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
-    homepage = "https://en.wikipedia.org/wiki/Sushi_(software)";
+    homepage = "https://gitlab.gnome.org/GNOME/sushi";
     description = "A quick previewer for Nautilus";
     mainProgram = "sushi";
     maintainers = teams.gnome.members;
