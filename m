From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grass: drop obsolete configure option
Date: Mon, 19 Feb 2024 11:30:23 +0000
Message-ID: <289948.patch.1cf3530490b0@nixpkgs.nixlore.dev>
In-Reply-To: <289948@nixpkgs.nixlore.dev>
References: <289948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289948/commits/1cf3530490b0fb9c922c114d954c68185000f019
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop obsolete `--with-wxwidgets` configure option.
---
 pkgs/applications/gis/grass/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
index c42984a8d6ff..7dbe74703766 100644
--- a/pkgs/applications/gis/grass/default.nix
+++ b/pkgs/applications/gis/grass/default.nix
@@ -107,7 +107,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-proj-share=${proj}/share/proj"
     "--with-pthread"
     "--with-readline"
-    "--with-wxwidgets"
     "--with-zstd"
     "--without-opengl"
   ] ++ lib.optionals stdenv.isLinux [
