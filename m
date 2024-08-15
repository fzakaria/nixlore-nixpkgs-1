From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pwntools: 4.12.0 -> 4.13.0
Date: Thu, 15 Aug 2024 21:38:33 +0000
Message-ID: <334965.patch.3ef6ee8fa92d@nixpkgs.nixlore.dev>
In-Reply-To: <334965@nixpkgs.nixlore.dev>
References: <334965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334965/commits/3ef6ee8fa92d974cad7cce19765b83e1b78ce575
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pwntools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
index 6ab1dedd83fa..f3f03d407c20 100644
--- a/pkgs/development/python-modules/pwntools/default.nix
+++ b/pkgs/development/python-modules/pwntools/default.nix
@@ -30,12 +30,12 @@ let
 in
 buildPythonPackage rec {
   pname = "pwntools";
-  version = "4.12.0";
+  version = "4.13.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-MgKFvZJmFS/bo7gd46MeYaJQdmRVB6ONhfNOGxWZjrE=";
+    hash = "sha256-HVyiU4PsEPtk4o0ULB2Gj5HqHFOpPTUx0wFdgwgo08M=";
   };
 
   postPatch = ''
