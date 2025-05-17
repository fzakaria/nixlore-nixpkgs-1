From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python313Packages.pycares: 4.5.0 -> 4.8.0
Date: Sat, 17 May 2025 22:56:22 +0000
Message-ID: <408185.patch.a212dc39d65f@nixpkgs.nixlore.dev>
In-Reply-To: <408185@nixpkgs.nixlore.dev>
References: <408185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408185/commits/a212dc39d65f303a6bf1e6501c6030c4ab7a2c38
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/saghul/pycares/releases/tag/pycares-4.8.0
---
 pkgs/development/python-modules/pycares/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycares/default.nix b/pkgs/development/python-modules/pycares/default.nix
index 06ee28ba55fe..a99339a444cd 100644
--- a/pkgs/development/python-modules/pycares/default.nix
+++ b/pkgs/development/python-modules/pycares/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pycares";
-  version = "4.5.0";
+  version = "4.8.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-AltsL/6k6fuPmglzgcL+yySv8j+9aQbnDaIuybpg4Z0=";
+    hash = "sha256-L8Lr+rlg9lSz488IpzJIaVDamTk6ZX+LRGGK0+0tOcE=";
   };
 
   buildInputs = [ c-ares ];
