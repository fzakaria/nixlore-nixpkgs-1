From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.types-html5lib: 1.1.11.20240217 -> 1.1.11.20240221
Date: Wed, 21 Feb 2024 07:50:02 +0000
Message-ID: <290380.patch.c06f0af9edc1@nixpkgs.nixlore.dev>
In-Reply-To: <290380@nixpkgs.nixlore.dev>
References: <290380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290380/commits/c06f0af9edc11837b809845cf8ca97b0159e430c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-html5lib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-html5lib/default.nix b/pkgs/development/python-modules/types-html5lib/default.nix
index 577782095ec5..8668b6fdad58 100644
--- a/pkgs/development/python-modules/types-html5lib/default.nix
+++ b/pkgs/development/python-modules/types-html5lib/default.nix
@@ -6,12 +6,12 @@
 
 buildPythonPackage rec {
   pname = "types-html5lib";
-  version = "1.1.11.20240217";
+  version = "1.1.11.20240221";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-58YJ/Bz9M7ZmxRXRXKKJNjWcWlbQs41aYma/L1HK9Ow=";
+    hash = "sha256-mkKut60hArzno+NNCt/KSyXT2qLVTX4JUqiEXzrZCaI=";
   };
 
   nativeBuildInputs = [
