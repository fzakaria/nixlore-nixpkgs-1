From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] mapnik: remove libxml http workaround
Date: Wed, 23 Oct 2024 11:30:11 +0000
Message-ID: <350694.patch.c6b0d91ee906@nixpkgs.nixlore.dev>
In-Reply-To: <350694@nixpkgs.nixlore.dev>
References: <350694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350694/commits/c6b0d91ee906af8258fbbd67a68a6137585e5a74
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mapnik/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mapnik/default.nix b/pkgs/development/libraries/mapnik/default.nix
index f096a4a3067d..8662434554ea 100644
--- a/pkgs/development/libraries/mapnik/default.nix
+++ b/pkgs/development/libraries/mapnik/default.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
     python3
     sqlite
     zlib
-    (libxml2.override { enableHttp = true; })
+    libxml2
     postgresql
     protozero
     sparsehash
