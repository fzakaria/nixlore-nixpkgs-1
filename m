From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyctr: 0.7.5 -> 0.7.6
Date: Wed, 02 Apr 2025 08:17:29 +0000
Message-ID: <395414.patch.cd8cbce262c1@nixpkgs.nixlore.dev>
In-Reply-To: <395414@nixpkgs.nixlore.dev>
References: <395414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395414/commits/cd8cbce262c1eae6e1713841470e51925b9c4b57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyctr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyctr/default.nix b/pkgs/development/python-modules/pyctr/default.nix
index 1267085c86e8..a3280adc4726 100644
--- a/pkgs/development/python-modules/pyctr/default.nix
+++ b/pkgs/development/python-modules/pyctr/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pyctr";
-  version = "0.7.5";
+  version = "0.7.6";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-fiDJWcypFabnUoS313f56ypDuDrLASHrkk0Em8bymmw=";
+    hash = "sha256-8Vgesn/uLe9rq2JqdUy0qL9FOmglJ7vxr5gRsGNGhAI=";
   };
 
   propagatedBuildInputs = [ pycryptodomex ];
