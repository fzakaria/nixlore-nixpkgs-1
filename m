From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.picosvg: 0.22.1 -> 0.22.3
Date: Wed, 30 Apr 2025 07:27:46 +0000
Message-ID: <402987.patch.02f8a349e741@nixpkgs.nixlore.dev>
In-Reply-To: <402987@nixpkgs.nixlore.dev>
References: <402987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402987/commits/02f8a349e7412a8b8a9dddb8e503a1c783baa764
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/picosvg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/picosvg/default.nix b/pkgs/development/python-modules/picosvg/default.nix
index 5037f306ac53..d73007bf2503 100644
--- a/pkgs/development/python-modules/picosvg/default.nix
+++ b/pkgs/development/python-modules/picosvg/default.nix
@@ -11,14 +11,14 @@
 }:
 buildPythonPackage rec {
   pname = "picosvg";
-  version = "0.22.1";
+  version = "0.22.3";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-jG1rfamegnX8GXDwqkGFBFzUeycRLDObJvGbxNk6OpM=";
+    hash = "sha256-ocdHF0kYnfllpvul32itu1QtlDrqVeq5sT8Ecb5V1yk=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
