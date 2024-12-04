From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.nskeyedunarchiver: 1.2 -> 1.5
Date: Wed, 04 Dec 2024 09:24:37 +0000
Message-ID: <361709.patch.f4cffd1e27a9@nixpkgs.nixlore.dev>
In-Reply-To: <361709@nixpkgs.nixlore.dev>
References: <361709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361709/commits/f4cffd1e27a92b66434b0d740a45afcca8181f28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nskeyedunarchiver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nskeyedunarchiver/default.nix b/pkgs/development/python-modules/nskeyedunarchiver/default.nix
index ed4e5ac35f5c..1141248f8457 100644
--- a/pkgs/development/python-modules/nskeyedunarchiver/default.nix
+++ b/pkgs/development/python-modules/nskeyedunarchiver/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "nskeyedunarchiver";
-  version = "1.2";
+  version = "1.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "NSKeyedUnArchiver";
-    hash = "sha256-OZWPGH8ggYYKxeg6CGyft6ZM9Yx/43z7YylzXlQcTVg=";
+    hash = "sha256-7toEgAIYFzNuD/6sqAN3wajwjsxfwGvkg7SMRLrUFPQ=";
   };
 
   build-system = [ setuptools ];
