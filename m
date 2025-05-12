From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.picosvg: 0.22.1 -> 0.22.3
Date: Mon, 12 May 2025 12:55:14 +0000
Message-ID: <406439.patch.ff3e9e8a48a5@nixpkgs.nixlore.dev>
In-Reply-To: <406439@nixpkgs.nixlore.dev>
References: <406439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406439/commits/ff3e9e8a48a577ce8ce1fa9aaf72e3228b554b84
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
