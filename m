From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fake-useragent: 1.5.1 -> 2.0.3
Date: Sun, 15 Dec 2024 16:15:30 +0000
Message-ID: <365392.patch.cc9658d1b5fc@nixpkgs.nixlore.dev>
In-Reply-To: <365392@nixpkgs.nixlore.dev>
References: <365392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365392/commits/cc9658d1b5fc244e3b687fef9975ac560c1919c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fake-useragent/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fake-useragent/default.nix b/pkgs/development/python-modules/fake-useragent/default.nix
index 3d15da8d064b..99f9a27e060e 100644
--- a/pkgs/development/python-modules/fake-useragent/default.nix
+++ b/pkgs/development/python-modules/fake-useragent/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "fake-useragent";
-  version = "1.5.1";
+  version = "2.0.3";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,8 +19,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "fake-useragent";
     repo = "fake-useragent";
-    rev = "refs/tags/${version}";
-    hash = "sha256-BDXJJeT29GWkN9DoVl8sxXFpV/eMqu3mqlvMr2lzJM8=";
+    tag = version;
+    hash = "sha256-FmGk3Cc1Y2j6+JQsc2JK6D78ktuNCLmfkfY6dNLmpQ4=";
   };
 
   postPatch = ''
