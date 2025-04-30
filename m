From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] python312Packages.oslo-context: 5.7.0 -> 5.7.1
Date: Wed, 30 Apr 2025 22:40:02 +0000
Message-ID: <403165.patch.14f9072b1d14@nixpkgs.nixlore.dev>
In-Reply-To: <403165@nixpkgs.nixlore.dev>
References: <403165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403165/commits/14f9072b1d14bd8533fccd073269c6a17908746b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oslo-context/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-context/default.nix b/pkgs/development/python-modules/oslo-context/default.nix
index f81be99451f3..b0f254c09b63 100644
--- a/pkgs/development/python-modules/oslo-context/default.nix
+++ b/pkgs/development/python-modules/oslo-context/default.nix
@@ -10,13 +10,14 @@
 }:
 
 buildPythonPackage rec {
-  pname = "oslo.context";
-  version = "5.7.0";
+  pname = "oslo-context";
+  version = "5.7.1";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-OYxGC5z3yzl+3nliIj5LiAePsvvFNmWkejThsoiQ9M4=";
+    inherit version;
+    pname = "oslo_context";
+    hash = "sha256-DFEf4VNzKv8MGztEq9L1EAioPHB7uSm+4B4SVayWSIk=";
   };
 
   postPatch = ''
