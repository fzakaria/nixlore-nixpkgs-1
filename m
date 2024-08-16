From: "Otto Sabart" <seberm@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pydaikin: 2.13.2 -> 2.13.4
Date: Fri, 16 Aug 2024 11:15:17 +0000
Message-ID: <335086.patch.ca25d9620110@nixpkgs.nixlore.dev>
In-Reply-To: <335086@nixpkgs.nixlore.dev>
References: <335086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335086/commits/ca25d96201101b49af46667997be44d1bbd28b02
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydaikin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydaikin/default.nix b/pkgs/development/python-modules/pydaikin/default.nix
index e19269637f97..945be522b76f 100644
--- a/pkgs/development/python-modules/pydaikin/default.nix
+++ b/pkgs/development/python-modules/pydaikin/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "pydaikin";
-  version = "2.13.2";
+  version = "2.13.4";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "fredrike";
     repo = "pydaikin";
     rev = "refs/tags/v${version}";
-    hash = "sha256-eq6QE5yYPb9y7bNJwk3sLQp7Pw0PtWn2T/6J+ICfPsY=";
+    hash = "sha256-zttn1AlKeLtDBxoJd15uYfi1V8FYIwbADm864jnpSQs=";
   };
 
   build-system = [ setuptools ];
