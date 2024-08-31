From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fit-trackee: unpin authlib
Date: Sat, 31 Aug 2024 04:13:48 +0000
Message-ID: <338531.patch.9bff77d49708@nixpkgs.nixlore.dev>
In-Reply-To: <338531@nixpkgs.nixlore.dev>
References: <338531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338531/commits/9bff77d497089cc4f03d8e61bd72fedd1c5b570b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/geospatial/fit-trackee/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/geospatial/fit-trackee/default.nix b/pkgs/servers/geospatial/fit-trackee/default.nix
index a668268b2dce..72ddd146a88c 100644
--- a/pkgs/servers/geospatial/fit-trackee/default.nix
+++ b/pkgs/servers/geospatial/fit-trackee/default.nix
@@ -46,6 +46,7 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   pythonRelaxDeps = [
+    "authlib"
     "flask-limiter"
     "gunicorn"
     "pyjwt"
