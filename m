From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gpaw: 24.1.0 -> 25.1.0
Date: Wed, 15 Jan 2025 21:42:08 +0000
Message-ID: <374146.patch.332af29d45d3@nixpkgs.nixlore.dev>
In-Reply-To: <374146@nixpkgs.nixlore.dev>
References: <374146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374146/commits/332af29d45d382aedb5b0d285284d224b939a858
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update data sets 0.9.20000 -> 24.11.0
---
 pkgs/development/python-modules/gpaw/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gpaw/default.nix b/pkgs/development/python-modules/gpaw/default.nix
index 9b647af6e2b1..6d7791434b8e 100644
--- a/pkgs/development/python-modules/gpaw/default.nix
+++ b/pkgs/development/python-modules/gpaw/default.nix
@@ -68,22 +68,22 @@ let
     '';
   };
 
-  setupVersion = "0.9.20000";
+  setupVersion = "24.11.0";
   pawDataSets = fetchurl {
     url = "https://wiki.fysik.dtu.dk/gpaw-files/gpaw-setups-${setupVersion}.tar.gz";
-    sha256 = "07yldxnn38gky39fxyv3rfzag9p4lb0xfpzn15wy2h9aw4mnhwbc";
+    hash = "sha256-lkyBzCj3+RpGhtPTGCxOvaMO+wnT+Wt/lerjFGSZwRA=";
   };
 in
 buildPythonPackage rec {
   pname = "gpaw";
-  version = "24.1.0";
+  version = "25.1.0";
   format = "setuptools";
 
   src = fetchFromGitLab {
     owner = "gpaw";
     repo = pname;
     rev = version;
-    hash = "sha256-8eX50F124R46dGN2rJS/dDvPeDmEm7XpVyTiOAjMKyI=";
+    hash = "sha256-tdS383qT6hBr5hOqjoFS36nRSS2vdVkUR7sExwjWhng=";
   };
 
   # `inetutils` is required because importing `gpaw`, as part of
