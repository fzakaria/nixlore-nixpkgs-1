From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] python313Packages.onvif-zeep-async: 3.1.13 -> 3.2.3
Date: Tue, 21 Jan 2025 00:10:20 +0000
Message-ID: <375408.patch.6db111e6cca4@nixpkgs.nixlore.dev>
In-Reply-To: <375408@nixpkgs.nixlore.dev>
References: <375408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375408/commits/6db111e6cca47f630cf8417c4dab2803aca611b2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvideolibs/python-onvif-zeep-async/releases/tag/v3.2.3
---
 pkgs/development/python-modules/onvif-zeep-async/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onvif-zeep-async/default.nix b/pkgs/development/python-modules/onvif-zeep-async/default.nix
index 892b558f92d3..c5cf75d8bcd7 100644
--- a/pkgs/development/python-modules/onvif-zeep-async/default.nix
+++ b/pkgs/development/python-modules/onvif-zeep-async/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "onvif-zeep-async";
-  version = "3.1.13";
+  version = "3.2.3";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "openvideolibs";
     repo = "python-onvif-zeep-async";
     tag = "v${version}";
-    hash = "sha256-Z9LtKcgyebmdrChRz0QwiQdnrtcIVeCtKQAvL9gBMY4=";
+    hash = "sha256-guxep37d/MT9dp+sugfH0Ik2aIiwBSpx8x9Jj7OlNvw=";
   };
 
   build-system = [ setuptools ];
