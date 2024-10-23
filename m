From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] gdal: remove libxml http workaround
Date: Wed, 23 Oct 2024 11:30:07 +0000
Message-ID: <350694.patch.233ccbf5200a@nixpkgs.nixlore.dev>
In-Reply-To: <350694@nixpkgs.nixlore.dev>
References: <350694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350694/commits/233ccbf5200a2e0252ae9490d1ebdcb4341131f9
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index dd589ddd7eaa..d88527b138c2 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -189,7 +189,7 @@ stdenv.mkDerivation (finalAttrs: {
       json_c
       lerc
       xz
-      (libxml2.override { enableHttp = true; })
+      libxml2
       lz4
       openjpeg
       openssl
