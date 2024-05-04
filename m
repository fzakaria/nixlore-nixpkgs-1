From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lxml: 5.1.0 -> 5.2.1
Date: Sat, 04 May 2024 17:29:46 +0000
Message-ID: <309077.patch.c98026f60a6d@nixpkgs.nixlore.dev>
In-Reply-To: <309077@nixpkgs.nixlore.dev>
References: <309077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309077/commits/c98026f60a6d658a9ac47a85acdcccc0ea656b13
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lxml/lxml/blob/lxml-5.2.1/CHANGES.txt
https://github.com/lxml/lxml/compare/refs/tags/lxml-5.1.0...lxml-5.2.1
---
 pkgs/development/python-modules/lxml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lxml/default.nix b/pkgs/development/python-modules/lxml/default.nix
index d1d7036eda2e..78b9a29d6d58 100644
--- a/pkgs/development/python-modules/lxml/default.nix
+++ b/pkgs/development/python-modules/lxml/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "lxml";
-  version = "5.1.0";
+  version = "5.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lxml";
     repo = "lxml";
     rev = "refs/tags/lxml-${version}";
-    hash = "sha256-eWLYzZWatYDmhuBTZynsdytlNFKKmtWQ1XIyzVD8sDY=";
+    hash = "sha256-9ifySgpTt4kBXOWv0fVGmP4SgH0JLIOBOoulmvrRj1w=";
   };
 
   # setuptoolsBuildPhase needs dependencies to be passed through nativeBuildInputs
