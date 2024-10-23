From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] mapserver: remove libxml http workaround
Date: Wed, 23 Oct 2024 11:30:09 +0000
Message-ID: <350694.patch.abd030bac740@nixpkgs.nixlore.dev>
In-Reply-To: <350694@nixpkgs.nixlore.dev>
References: <350694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350694/commits/abd030bac74064d71227070ea51af2f636cdd3c0
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapserver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mapserver/package.nix b/pkgs/by-name/ma/mapserver/package.nix
index 43996b4c92d5..41218308567d 100644
--- a/pkgs/by-name/ma/mapserver/package.nix
+++ b/pkgs/by-name/ma/mapserver/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
     libjpeg
     libpng
     librsvg
-    (libxml2.override { enableHttp = true; })
+    libxml2
     postgresql
     proj
     protobufc
