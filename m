From: "Raphael Borun Das Gupta" <git@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] osm2pgsql: add geospatial team to maintainers
Date: Sun, 11 Feb 2024 18:13:52 +0000
Message-ID: <288107.patch.bdf0b68c0802@nixpkgs.nixlore.dev>
In-Reply-To: <288107@nixpkgs.nixlore.dev>
References: <288107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288107/commits/bdf0b68c080204b9d7814a658c868e1b5037380d
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/osm2pgsql/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/osm2pgsql/default.nix b/pkgs/tools/misc/osm2pgsql/default.nix
index addfb26dfe3f..59ea5afb0e93 100644
--- a/pkgs/tools/misc/osm2pgsql/default.nix
+++ b/pkgs/tools/misc/osm2pgsql/default.nix
@@ -72,6 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://osm2pgsql.org";
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ jglukasik das-g ];
+    maintainers = with maintainers; teams.geospatial.members ++ [ jglukasik das-g ];
   };
 })
