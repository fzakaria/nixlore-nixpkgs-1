From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.robotframework-databaselibrary: add missing dependency
Date: Mon, 29 Jan 2024 22:48:23 +0000
Message-ID: <284854.patch.ee690c0c4bca@nixpkgs.nixlore.dev>
In-Reply-To: <284854@nixpkgs.nixlore.dev>
References: <284854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284854/commits/ee690c0c4bca5416c24e0dc2ee4540f4a24e33bb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/robotframework-databaselibrary/default.nix   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/robotframework-databaselibrary/default.nix b/pkgs/development/python-modules/robotframework-databaselibrary/default.nix
index d24bcf5bfc7a..9cf4e936ce9b 100644
--- a/pkgs/development/python-modules/robotframework-databaselibrary/default.nix
+++ b/pkgs/development/python-modules/robotframework-databaselibrary/default.nix
@@ -3,6 +3,7 @@
 , fetchPypi
 , setuptools
 , robotframework
+, robotframework-excellib
 }:
 
 buildPythonPackage rec {
@@ -22,6 +23,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     robotframework
+    robotframework-excellib
   ];
 
   # unit tests are impure
