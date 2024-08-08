From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.homf: 1.0.0 -> 1.1.1
Date: Thu, 08 Aug 2024 02:40:51 +0000
Message-ID: <333138.patch.ed80d53531f9@nixpkgs.nixlore.dev>
In-Reply-To: <333138@nixpkgs.nixlore.dev>
References: <333138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333138/commits/ed80d53531f92e43b094f6ee0f50ffafd1d3bdbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/homf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/homf/default.nix b/pkgs/development/python-modules/homf/default.nix
index 2e411eedc7e8..62185521fa61 100644
--- a/pkgs/development/python-modules/homf/default.nix
+++ b/pkgs/development/python-modules/homf/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "homf";
-  version = "1.0.0";
+  version = "1.1.1";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "duckinator";
     repo = "homf";
     rev = "refs/tags/v${version}";
-    hash = "sha256-PU5VjBIVSMupTBh/qvVuZSFWpBbJOylCR02lONn9/qw=";
+    hash = "sha256-fDH6uJ2d/Jsnuudv+Qlv1tr3slxOJWh7b4smGS32n9A=";
   };
 
   build-system = [ hatchling ];
