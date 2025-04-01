From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.scim2-tester: 0.1.13 -> 0.1.14
Date: Tue, 01 Apr 2025 22:52:44 +0000
Message-ID: <395324.patch.c19d652ad59b@nixpkgs.nixlore.dev>
In-Reply-To: <395324@nixpkgs.nixlore.dev>
References: <395324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395324/commits/c19d652ad59b3d43a2ca2fd93b8506dcc4b0ff9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scim2-tester/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scim2-tester/default.nix b/pkgs/development/python-modules/scim2-tester/default.nix
index 29a4853f8a5f..93de7bf9f384 100644
--- a/pkgs/development/python-modules/scim2-tester/default.nix
+++ b/pkgs/development/python-modules/scim2-tester/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "scim2-tester";
-  version = "0.1.13";
+  version = "0.1.14";
 
   pyproject = true;
 
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit version;
     pname = "scim2_tester";
-    hash = "sha256-Jpfxyok46fRCW3aAOFb0BTEI++Ou5lob/0RsoXgzkxk=";
+    hash = "sha256-QoqD0dgEuL0VJ6vc6K76G7ipl7rKjlzJuTwFCnfS/64=";
   };
 
   build-system = [ hatchling ];
