From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.rova: 0.3.0 -> 0.4.0
Date: Thu, 22 Feb 2024 19:52:29 +0000
Message-ID: <290695.patch.3d1eb2a8de34@nixpkgs.nixlore.dev>
In-Reply-To: <290695@nixpkgs.nixlore.dev>
References: <290695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290695/commits/3d1eb2a8de34a79261cdf11114a3df0f5ef0db4d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GidoHakvoort/rova/compare/v0.3.0...v0.4.0
---
 pkgs/development/python-modules/rova/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rova/default.nix b/pkgs/development/python-modules/rova/default.nix
index 5f419615dd53..9135d5e4e8fc 100644
--- a/pkgs/development/python-modules/rova/default.nix
+++ b/pkgs/development/python-modules/rova/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "rova";
-  version = "0.3.0";
+  version = "0.4.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "GidoHakvoort";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-TLL9Ta+7Xd55hGTTXjc6CBMj+tW1LpFrprpsnGqZvkQ=";
+    hash = "sha256-6tICjph+ffS6OSMxzR4ANB4Q6sG1AKAgUN83DyEGpvo=";
   };
 
   propagatedBuildInputs = [
