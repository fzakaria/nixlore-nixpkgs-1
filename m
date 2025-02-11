From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyexcel-io: 0.6.7 -> 0.6.7.1
Date: Tue, 11 Feb 2025 10:32:31 +0000
Message-ID: <381124.patch.33440ed3eabf@nixpkgs.nixlore.dev>
In-Reply-To: <381124@nixpkgs.nixlore.dev>
References: <381124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381124/commits/33440ed3eabfef4925df82135ba16976f340a1c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyexcel-io/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexcel-io/default.nix b/pkgs/development/python-modules/pyexcel-io/default.nix
index a1b0ed35318f..8ec7dad0213c 100644
--- a/pkgs/development/python-modules/pyexcel-io/default.nix
+++ b/pkgs/development/python-modules/pyexcel-io/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pyexcel-io";
-  version = "0.6.7";
+  version = "0.6.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyexcel";
     repo = "pyexcel-io";
     tag = "v${version}";
-    hash = "sha256-fRayB+XKWpPson64lbJ0KvCK75+H2H2Kd18Jc7ocJPU=";
+    hash = "sha256-DBiHHiKXR26/WPJDmEZpRgjvJitFaidbV41Tvn0etLY=";
   };
 
   build-system = [ setuptools ];
