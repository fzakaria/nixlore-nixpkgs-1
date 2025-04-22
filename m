From: "Joaqim Planstedt" <mail@joaqim.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commitizen: 4.5.0 -> 4.6.0
Date: Tue, 22 Apr 2025 17:38:47 +0000
Message-ID: <400891.patch.492248f5364b@nixpkgs.nixlore.dev>
In-Reply-To: <400891@nixpkgs.nixlore.dev>
References: <400891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400891/commits/492248f5364b9c4ae1a137e347c815974eba8cee
X-GitHub-Login: Joaqim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/commitizen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/commitizen/default.nix b/pkgs/development/python-modules/commitizen/default.nix
index 381d55fd5b02..dab1786c7349 100644
--- a/pkgs/development/python-modules/commitizen/default.nix
+++ b/pkgs/development/python-modules/commitizen/default.nix
@@ -31,7 +31,7 @@
 
 buildPythonPackage rec {
   pname = "commitizen";
-  version = "4.5.0";
+  version = "4.6.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     owner = "commitizen-tools";
     repo = "commitizen";
     tag = "v${version}";
-    hash = "sha256-J3jwCgiwM2SOJJ8tpXNxHodyhkMb631cb1Usr8Cnwx0=";
+    hash = "sha256-tn87aMJf6UeiTaMmG7Yr+1MenGBTSWrNRIM+QME+8uI=";
   };
 
   pythonRelaxDeps = [
