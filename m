From: "Tom Hunze" <github@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.jedi: 0.19.1-unstable-2024-10-17 -> 0.19.2
Date: Thu, 14 Nov 2024 17:17:21 +0000
Message-ID: <355947.patch.30384558d06e@nixpkgs.nixlore.dev>
In-Reply-To: <355947@nixpkgs.nixlore.dev>
References: <355947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355947/commits/30384558d06ee7b66723d29d7e3b81683712c7bd
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jedi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
index b5202d560a3d..8e31fe41c780 100644
--- a/pkgs/development/python-modules/jedi/default.nix
+++ b/pkgs/development/python-modules/jedi/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "jedi";
-  version = "0.19.1-unstable-2024-10-17";
+  version = "0.19.2";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
@@ -26,8 +26,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "davidhalter";
     repo = "jedi";
-    rev = "30adf43a8929ade8a9e0abee6921a5043c962215";
-    hash = "sha256-ytpNKpbaisdd+BXsZBpJV09JRCrX1JcKAelDpIW0bR8=";
+    rev = "v${version}";
+    hash = "sha256-2nDQJS6LIaq91PG3Av85OMFfs1ZwId00K/kvog3PGXE=";
     fetchSubmodules = true;
   };
 
