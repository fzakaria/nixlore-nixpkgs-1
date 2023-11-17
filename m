From: "tu-maurice" <valentin.gehrke@zom.bi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.somajo: fix build
Date: Fri, 17 Nov 2023 20:48:54 +0000
Message-ID: <268175.patch.d8d435fd8f72@nixpkgs.nixlore.dev>
In-Reply-To: <268175@nixpkgs.nixlore.dev>
References: <268175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268175/commits/d8d435fd8f721ce297e3f966be7c801b61fe3e52
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/somajo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/somajo/default.nix b/pkgs/development/python-modules/somajo/default.nix
index 0c953e20c5fb..3507435892b5 100644
--- a/pkgs/development/python-modules/somajo/default.nix
+++ b/pkgs/development/python-modules/somajo/default.nix
@@ -10,7 +10,7 @@
 buildPythonPackage rec {
   pname = "somajo";
   version = "2.3.1";
-  pyproject = true;
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
