From: "Maxine Aubrey" <max@ine.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome.anjuta: fix homepage
Date: Thu, 14 Mar 2024 20:46:38 +0000
Message-ID: <295974.patch.93e1722deea1@nixpkgs.nixlore.dev>
In-Reply-To: <295974@nixpkgs.nixlore.dev>
References: <295974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295974/commits/93e1722deea122f97b43329463b21beb03dc5fe4
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/devtools/anjuta/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/devtools/anjuta/default.nix b/pkgs/desktops/gnome/devtools/anjuta/default.nix
index 5b841557b6b2..ad94e50a6038 100644
--- a/pkgs/desktops/gnome/devtools/anjuta/default.nix
+++ b/pkgs/desktops/gnome/devtools/anjuta/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Software development studio";
-    homepage = "http://anjuta.org/";
+    homepage = "https://gitlab.gnome.org/Archive/anjuta/";
     license = licenses.gpl2;
     maintainers = with maintainers; [];
     platforms = platforms.linux;
