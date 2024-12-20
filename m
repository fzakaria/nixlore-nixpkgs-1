From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] inkscape: add x123 as maintainer
Date: Fri, 20 Dec 2024 13:07:07 +0000
Message-ID: <366809.patch.c02be3fc277b@nixpkgs.nixlore.dev>
In-Reply-To: <366809@nixpkgs.nixlore.dev>
References: <366809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366809/commits/c02be3fc277bc457b39901db30659cd5fede7502
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 989f87745ba2ba6225ca200a1820756cd4b96656)
---
 pkgs/applications/graphics/inkscape/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index cce9b28d2917..40cd5cd0c7e3 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -190,6 +190,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       jtojnar
+      x123
     ];
     platforms = lib.platforms.all;
     mainProgram = "inkscape";
