From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.teamcity-messages: 1.32 -> 1.33
Date: Sat, 01 Feb 2025 00:01:08 +0000
Message-ID: <378381.patch.272d208437b5@nixpkgs.nixlore.dev>
In-Reply-To: <378381@nixpkgs.nixlore.dev>
References: <378381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378381/commits/272d208437b541a8183a3e68090f51e3509b4682
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JetBrains/teamcity-messages/compare/v1.32...v1.33
---
 pkgs/development/python-modules/teamcity-messages/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/teamcity-messages/default.nix b/pkgs/development/python-modules/teamcity-messages/default.nix
index b68f7acbca92..ffa681efeab7 100644
--- a/pkgs/development/python-modules/teamcity-messages/default.nix
+++ b/pkgs/development/python-modules/teamcity-messages/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "teamcity-messages";
-  version = "1.32";
+  version = "1.33";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "JetBrains";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-9az7kD7nKqMF2b3/eFgF+pOKKIYLvTy2sf4TSJfHRnA=";
+    hash = "sha256-BAwAfe54J+gbbiz03Yiu3eC/9RnI7P0mfR3nfM1oKZw=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
