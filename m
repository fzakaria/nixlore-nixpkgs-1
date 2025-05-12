From: "Daniel Thwaites" <danth@danth.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-calculator: set `meta.mainProgram`
Date: Mon, 12 May 2025 17:42:33 +0000
Message-ID: <406516.patch.eb448f2acd71@nixpkgs.nixlore.dev>
In-Reply-To: <406516@nixpkgs.nixlore.dev>
References: <406516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406516/commits/eb448f2acd715f3b53f01f4b190745b9c8053748
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-calculator/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnome-calculator/package.nix b/pkgs/by-name/gn/gnome-calculator/package.nix
index ce4880b41f97..098944c87b15 100644
--- a/pkgs/by-name/gn/gnome-calculator/package.nix
+++ b/pkgs/by-name/gn/gnome-calculator/package.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://apps.gnome.org/Calculator/";
     description = "Application that solves mathematical equations and is suitable as a default application in a Desktop environment";
+    mainProgram = "gnome-calculator";
     teams = [ teams.gnome ];
     license = licenses.gpl3Plus;
     platforms = platforms.unix;
