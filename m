From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.versioningit: 3.1.1 -> 3.1.2
Date: Fri, 09 Aug 2024 15:47:03 +0000
Message-ID: <333483.patch.3d856e4c3b97@nixpkgs.nixlore.dev>
In-Reply-To: <333483@nixpkgs.nixlore.dev>
References: <333483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333483/commits/3d856e4c3b978e7dbc0ed7c7035a4aa6df665c71
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://versioningit.readthedocs.io/en/latest/changelog.html#v3-1-2-2024-07-20
---
 pkgs/development/python-modules/versioningit/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/versioningit/default.nix b/pkgs/development/python-modules/versioningit/default.nix
index 68729dc107ba..9abbf8bba33b 100644
--- a/pkgs/development/python-modules/versioningit/default.nix
+++ b/pkgs/development/python-modules/versioningit/default.nix
@@ -19,17 +19,16 @@
 
 buildPythonPackage rec {
   pname = "versioningit";
-  version = "3.1.1";
+  version = "3.1.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-sLpYblrwi4fb4zVAgpEKHQUCw2IC1JbhrmDvO0HuKcE=";
+    hash = "sha256-Tbg+2Z9WsH2DlAvuNEXKRsoSDRO2swTNtftE5apO3sA=";
   };
 
-
   nativeBuildInputs = [ hatchling ];
 
   propagatedBuildInputs =
