From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/development/python-modules/pyghmi/default.nix
Date: Fri, 21 Feb 2025 08:49:08 +0000
Message-ID: <383866.patch.2d7004e122ce@nixpkgs.nixlore.dev>
In-Reply-To: <383866@nixpkgs.nixlore.dev>
References: <383866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383866/commits/2d7004e122ce6a7432676c2d93604f7d7ff9ecde
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyghmi/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyghmi/default.nix b/pkgs/development/python-modules/pyghmi/default.nix
index 63be8307d296..5919b94fbeb9 100644
--- a/pkgs/development/python-modules/pyghmi/default.nix
+++ b/pkgs/development/python-modules/pyghmi/default.nix
@@ -23,7 +23,10 @@ buildPythonPackage rec {
     hash = "sha256-nJEL9x/+fZT/vpAKL5qVLXYVPcMvUXT9WSEvHzOrGZU=";
   };
 
-  build-system = [ pbr setuptools ];
+  build-system = [
+    pbr
+    setuptools
+  ];
 
   nativeCheckInputs = [
     coverage
