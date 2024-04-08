From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tegola: add geospatial team to maintainers
Date: Mon, 08 Apr 2024 02:49:59 +0000
Message-ID: <302483.patch.59da012b5b24@nixpkgs.nixlore.dev>
In-Reply-To: <302483@nixpkgs.nixlore.dev>
References: <302483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302483/commits/59da012b5b2491d14b4ba064efd0479e55a4ca3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/geospatial/tegola/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/geospatial/tegola/default.nix b/pkgs/servers/geospatial/tegola/default.nix
index 163981b9a8ff..0708c3afe7dc 100644
--- a/pkgs/servers/geospatial/tegola/default.nix
+++ b/pkgs/servers/geospatial/tegola/default.nix
@@ -21,7 +21,7 @@ buildGoModule rec {
     homepage = "https://www.tegola.io/";
     description = "Mapbox Vector Tile server";
     mainProgram = "tegola";
-    maintainers = with maintainers; [ ingenieroariel ];
+    maintainers = with maintainers; teams.geospatial.members ++ [ ingenieroariel ];
     license = licenses.mit;
   };
 }
