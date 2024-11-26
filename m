From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ecoaliface: 0.5.0 -> 0.7.0
Date: Tue, 26 Nov 2024 11:41:39 +0000
Message-ID: <359249.patch.8e239a2e6c76@nixpkgs.nixlore.dev>
In-Reply-To: <359249@nixpkgs.nixlore.dev>
References: <359249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359249/commits/8e239a2e6c76b971a1dd8562c8cbdfce01af8d4f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ecoaliface/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ecoaliface/default.nix b/pkgs/development/python-modules/ecoaliface/default.nix
index 590645509304..ccdb69584138 100644
--- a/pkgs/development/python-modules/ecoaliface/default.nix
+++ b/pkgs/development/python-modules/ecoaliface/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "ecoaliface";
-  version = "0.5.0";
+  version = "0.7.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "f17b3452cfd31bb8c3509d59b846889c81db5fb85082c061c32703162cbe9083";
+    sha256 = "sha256-Z1O+Lkq1sIpjkz0N4g4FCUzTw51V4fYxlUVg+2sZ/ac=";
   };
 
   propagatedBuildInputs = [ requests ];
