From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] onedrivegui: 1.0.3 -> 1.1.0rc3
Date: Wed, 04 Sep 2024 17:19:14 +0000
Message-ID: <339591.patch.9a89dc1cff1e@nixpkgs.nixlore.dev>
In-Reply-To: <339591@nixpkgs.nixlore.dev>
References: <339591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339591/commits/9a89dc1cff1e9983407f623b83bd1eb640c8f77f
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onedrivegui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
index 53dda082e8d5..045b0e2b468c 100644
--- a/pkgs/by-name/on/onedrivegui/package.nix
+++ b/pkgs/by-name/on/onedrivegui/package.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "1.0.3";
+  version = "1.1.0rc3";
 
   setupPy = writeText "setup.py" ''
     from setuptools import setup
@@ -31,7 +31,7 @@ python3Packages.buildPythonApplication rec {
     owner = "bpozdena";
     repo = "OneDriveGUI";
     rev = "v${version}";
-    hash = "sha256-HutziAzhIDYP8upNPieL2GNrxPBHUCVs09FFxdSqeBs=";
+    hash = "sha256-d5NAcT3x9R/2DVQKZsw4GH63nTlVFsvkWwMrb42s18s=";
   };
 
   nativeBuildInputs = [ copyDesktopItems makeWrapper ];
