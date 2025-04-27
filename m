From: "Naufal Fikri" <naufal@naufik.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.marqo: 3.11.0 -> 3.12.0
Date: Sun, 27 Apr 2025 09:02:07 +0000
Message-ID: <402236.patch.ab9f9e7b07ad@nixpkgs.nixlore.dev>
In-Reply-To: <402236@nixpkgs.nixlore.dev>
References: <402236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402236/commits/ab9f9e7b07ad27c57492c10ac8eb511ec593cf2c
X-GitHub-Login: naufik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/marqo/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/marqo/default.nix b/pkgs/development/python-modules/marqo/default.nix
index eeb794c22fc4..3e9c98a5d5f4 100644
--- a/pkgs/development/python-modules/marqo/default.nix
+++ b/pkgs/development/python-modules/marqo/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   name = "marqo";
-  version = "3.11.0";
+  version = "3.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "marqo-ai";
     repo = "py-marqo";
     rev = "refs/tags/${version}";
-    hash = "sha256-8BcYJZ7tXkuvtQzopZO9bvLXAJQdd8MnQflVTawTaw0=";
+    hash = "sha256-phO7aR7kQJHw5qxrpMI5DtOaXlaHMsKfaC3UquyD/Rw=";
   };
 
   build-system = [ setuptools ];
@@ -61,7 +61,6 @@ buildPythonPackage rec {
     packaging
     pydantic
     requests
-
   ];
 
   pythonRemoveDeps = [ "urllib3" ];
