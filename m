From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.dacite: 1.8.1 -> 1.9.2
Date: Mon, 24 Feb 2025 23:26:03 +0000
Message-ID: <384901.patch.b563c4dbd182@nixpkgs.nixlore.dev>
In-Reply-To: <384901@nixpkgs.nixlore.dev>
References: <384901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384901/commits/b563c4dbd1826514dfafe18d5ef186af21ad8991
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/konradhalas/dacite/compare/refs/tags/v1.8.1...v1.9.2

Changelog: https://github.com/konradhalas/dacite/blob/v1.9.2/CHANGELOG.md
---
 pkgs/development/python-modules/dacite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dacite/default.nix b/pkgs/development/python-modules/dacite/default.nix
index 5041a06a8e16..24a9c33edfb5 100644
--- a/pkgs/development/python-modules/dacite/default.nix
+++ b/pkgs/development/python-modules/dacite/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "dacite";
-  version = "1.8.1";
+  version = "1.9.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "konradhalas";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-lvObQ+jyBH2s4GOwyDXEAYmG7ZGQN9WDqL8ftNItPCQ=";
+    hash = "sha256-mAPqWvBpkTbtzHpwtCSDXMNkoc8/hbRH3OIEeK2yStU=";
   };
 
   postPatch = ''
