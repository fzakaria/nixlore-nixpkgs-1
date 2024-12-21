From: "Mia Jasmin Bautista Sanchez" <mail@pyrolagus.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Remove pyrolagus as maintainer from SuperTuxKart.
Date: Sat, 21 Dec 2024 10:23:23 +0000
Message-ID: <367061.patch.f656f2471813@nixpkgs.nixlore.dev>
In-Reply-To: <367061@nixpkgs.nixlore.dev>
References: <367061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367061/commits/f656f24718138a90b26de9ce491b9e350db7929f
X-GitHub-Login: PyroLagus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/super-tux-kart/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/super-tux-kart/default.nix b/pkgs/games/super-tux-kart/default.nix
index 5e87d415a318..31aaf3a5f46b 100644
--- a/pkgs/games/super-tux-kart/default.nix
+++ b/pkgs/games/super-tux-kart/default.nix
@@ -164,7 +164,6 @@ stdenv.mkDerivation rec {
     homepage = "https://supertuxkart.net/";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [
-      pyrolagus
       peterhoeg
     ];
     platforms = with platforms; unix;
