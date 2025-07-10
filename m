From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optree: 0.14.1 -> 0.16.0
Date: Thu, 10 Jul 2025 15:56:27 +0000
Message-ID: <424084.patch.0863850f41fd@nixpkgs.nixlore.dev>
In-Reply-To: <424084@nixpkgs.nixlore.dev>
References: <424084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424084/commits/0863850f41fd00b31b19d6295a0856821deba027
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/optree/default.nix b/pkgs/development/python-modules/optree/default.nix
index f6ef3fd6b63f..a88e3f8ef541 100644
--- a/pkgs/development/python-modules/optree/default.nix
+++ b/pkgs/development/python-modules/optree/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "optree";
-  version = "0.14.1";
+  version = "0.16.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "metaopt";
     repo = "optree";
     tag = "v${version}";
-    hash = "sha256-5PIe/mXPNohwM0oNT/zSPmNUycjXuujtIFCki5t7V1I=";
+    hash = "sha256-KfR3j4I2+muoRFl7l7B9i2QhsJKWsGO7AOkYIMhQv/Q=";
   };
 
   dontUseCmakeConfigure = true;
