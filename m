From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python313Packages.pyflick: 1.1.2 -> 1.1.3
Date: Fri, 10 Jan 2025 00:02:58 +0000
Message-ID: <372513.patch.28328dfb02f8@nixpkgs.nixlore.dev>
In-Reply-To: <372513@nixpkgs.nixlore.dev>
References: <372513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372513/commits/28328dfb02f8a58c9c9abf685febd5d0816bdada
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ZephireNZ/PyFlick/releases/tag/v1.1.3
---
 pkgs/development/python-modules/pyflick/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyflick/default.nix b/pkgs/development/python-modules/pyflick/default.nix
index 6d21852ca348..8f657c52db51 100644
--- a/pkgs/development/python-modules/pyflick/default.nix
+++ b/pkgs/development/python-modules/pyflick/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pyflick";
-  version = "1.1.2";
+  version = "1.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ZephireNZ";
     repo = "PyFlick";
     tag = "v${version}";
-    hash = "sha256-Csm5gXMIGEhHgzN/7sO/1iM/wZklI2Jc0C69tgYWxnQ=";
+    hash = "sha256-JROtklRimr6I1/6+yYaDL6rNGSj7O15nI/C9ZSj6eFo=";
   };
 
   pythonRelaxDeps = [ "aiohttp" ];
