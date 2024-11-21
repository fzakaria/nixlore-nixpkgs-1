From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.colorlog: 6.8.2 -> 6.9.0
Date: Thu, 21 Nov 2024 10:56:55 +0000
Message-ID: <357870.patch.9a4c76651a86@nixpkgs.nixlore.dev>
In-Reply-To: <357870@nixpkgs.nixlore.dev>
References: <357870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357870/commits/9a4c76651a8609cec1977c1738dbab3cb190c418
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colorlog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/colorlog/default.nix b/pkgs/development/python-modules/colorlog/default.nix
index 8dfb12cf5f84..229db0606de5 100644
--- a/pkgs/development/python-modules/colorlog/default.nix
+++ b/pkgs/development/python-modules/colorlog/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "colorlog";
-  version = "6.8.2";
+  version = "6.9.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Pj4HmkH+taG2T5eLXqT0YECpTxHw6Lu4Jh49u+ymTUQ=";
+    hash = "sha256-v7pUobk7lPVOH0/kg5VyWj2S/SpK9wL2vXCUa9wMasI=";
   };
 
   nativeBuildInputs = [ setuptools ];
