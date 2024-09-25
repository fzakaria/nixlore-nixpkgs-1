From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.pivy: 0.6.8 -> 0.6.9
Date: Wed, 25 Sep 2024 16:27:32 +0000
Message-ID: <344470.patch.d37bed9df465@nixpkgs.nixlore.dev>
In-Reply-To: <344470@nixpkgs.nixlore.dev>
References: <344470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344470/commits/d37bed9df4659246e4d7f7a16810c483b6b3a652
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pivy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pivy/default.nix b/pkgs/development/python-modules/pivy/default.nix
index a5ad0d280fd8..023ceaa91138 100644
--- a/pkgs/development/python-modules/pivy/default.nix
+++ b/pkgs/development/python-modules/pivy/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pivy";
-  version = "0.6.8";
+  version = "0.6.9";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "coin3d";
     repo = "pivy";
     rev = "refs/tags/${version}";
-    hash = "sha256-y72nzZAelyRDR2JS73/0jo2x/XiDZpsERPZV3gzIhAI=";
+    hash = "sha256-wWM8eKTehWCIbRxxWkZ4YrYyeIJuzQaBOUMrW9a5MVo=";
   };
 
   dontUseCmakeConfigure = true;
