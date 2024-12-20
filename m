From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] inkscape: add Luflosi as maintainer
Date: Fri, 20 Dec 2024 13:07:08 +0000
Message-ID: <366809.patch.c4f63e973c18@nixpkgs.nixlore.dev>
In-Reply-To: <366809@nixpkgs.nixlore.dev>
References: <366809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366809/commits/c4f63e973c18b59ad8fef81261e20ccb1deb6690
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d4b61ee6e351ef4ae2eaa5584f12c9890bd0f885)
---
 pkgs/applications/graphics/inkscape/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 40cd5cd0c7e3..cdb866c73593 100644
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
