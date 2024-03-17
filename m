From: "Max Kochurov" <maxim.v.kochurov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.pymc: 5.11.0 -> 5.12.0
Date: Sun, 17 Mar 2024 14:23:49 +0000
Message-ID: <296665.patch.3728f8a145bd@nixpkgs.nixlore.dev>
In-Reply-To: <296665@nixpkgs.nixlore.dev>
References: <296665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296665/commits/3728f8a145bd166dee4d37336940a5fa7cb4fdba
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix
index ba547d6085ee..007a86f3b7c8 100644
--- a/pkgs/development/python-modules/pymc/default.nix
+++ b/pkgs/development/python-modules/pymc/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pymc";
-  version = "5.11.0";
+  version = "5.12.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "pymc-devs";
     repo = "pymc";
     rev = "refs/tags/v${version}";
-    hash = "sha256-D6mfu7PQ6dtFL8SRO1PPuTyY2xIxstQnWmDP7jVe4SI=";
+    hash = "sha256-m8PiEktvrfa5E71s6aPf42l9Iig0YBnand0F725dj2U=";
   };
 
   postPatch = ''
