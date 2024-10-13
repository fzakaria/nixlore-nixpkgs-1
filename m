From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] inkscape: add Luflosi as maintainer
Date: Sun, 13 Oct 2024 12:51:24 +0000
Message-ID: <348253.patch.d4b61ee6e351@nixpkgs.nixlore.dev>
In-Reply-To: <348253@nixpkgs.nixlore.dev>
References: <348253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348253/commits/d4b61ee6e351ef4ae2eaa5584f12c9890bd0f885
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/inkscape/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 01d3c01398be..f1484ca36974 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -191,6 +191,7 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       jtojnar
       x123
+      Luflosi
     ];
     platforms = lib.platforms.all;
     mainProgram = "inkscape";
