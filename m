From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/85] xdaliclock: change `${pname}` to string literal
Date: Tue, 20 Aug 2024 23:30:16 +0000
Message-ID: <336195.patch.3937243c7e3c@nixpkgs.nixlore.dev>
In-Reply-To: <336195@nixpkgs.nixlore.dev>
References: <336195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336195/commits/3937243c7e3c3e00e1e76694bfea4ffbef6d5452
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/xdaliclock/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/xdaliclock/default.nix b/pkgs/tools/misc/xdaliclock/default.nix
index 5bd2e719da72..9a5f348f1524 100644
--- a/pkgs/tools/misc/xdaliclock/default.nix
+++ b/pkgs/tools/misc/xdaliclock/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
   version = "2.48";
 
   src = fetchurl {
-    url = "https://www.jwz.org/xdaliclock/${pname}-${version}.tar.gz";
+    url = "https://www.jwz.org/xdaliclock/xdaliclock-${version}.tar.gz";
     hash = "sha256-BZiqjTSSAgvT/56OJDcKh4pDP9uqVhR5cCx89H+5FLQ=";
   };
 
