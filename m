From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python313Packages.aniso8601: 9.0.1 -> 10.0.0
Date: Fri, 10 Jan 2025 07:55:57 +0000
Message-ID: <372587.patch.eeb2d389d344@nixpkgs.nixlore.dev>
In-Reply-To: <372587@nixpkgs.nixlore.dev>
References: <372587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372587/commits/eeb2d389d3444a10ff2738df86437042ff48cf8b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aniso8601/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aniso8601/default.nix b/pkgs/development/python-modules/aniso8601/default.nix
index 0c10170d5c10..d29c26e2ce99 100644
--- a/pkgs/development/python-modules/aniso8601/default.nix
+++ b/pkgs/development/python-modules/aniso8601/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "aniso8601";
-  version = "9.0.1";
+  version = "10.0.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-cuMRdmfu32aVG7LZP0KWpWuUsHioqVkFoFJhH7PxuXM=";
+    hash = "sha256-/x0PwjRmiMYsAVFUcTasMOMiiW7YrzFu92AsR9qUJs8=";
   };
 
   propagatedBuildInputs = [ python-dateutil ];
