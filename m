From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/71] osm2pgsql: fixup
Date: Tue, 23 Apr 2024 03:55:06 +0000
Message-ID: <306172.patch.144e2b5e2670@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/144e2b5e2670f5242e48699df0a5e544e2800e82
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osm2pgsql/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/osm2pgsql/package.nix b/pkgs/by-name/os/osm2pgsql/package.nix
index 0ddfb737fcee..d806868638a3 100644
--- a/pkgs/by-name/os/osm2pgsql/package.nix
+++ b/pkgs/by-name/os/osm2pgsql/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     fmt
     libosmium
     nlohmann_json
-    opencv
+    (lib.getOutput "cxxdev" opencv)
     postgresql
     potrace
     proj
