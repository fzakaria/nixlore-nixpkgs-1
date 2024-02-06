From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] python311Packages.fsspec: 2023.10.0 -> 2024.2.0
Date: Tue, 06 Feb 2024 08:31:33 +0000
Message-ID: <286700.patch.edd1690181eb@nixpkgs.nixlore.dev>
In-Reply-To: <286700@nixpkgs.nixlore.dev>
References: <286700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286700/commits/edd1690181ebcd2c8e8c2249f652bf3afacdcb64
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fsspec/filesystem_spec/compare/refs/tags/2023.10.0...2024.2.0

Changelog: https://github.com/fsspec/filesystem_spec/raw/2024.2.0/docs/source/changelog.rst
---
 pkgs/development/python-modules/fsspec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fsspec/default.nix b/pkgs/development/python-modules/fsspec/default.nix
index a90fe66a48cc..008bb5a49842 100644
--- a/pkgs/development/python-modules/fsspec/default.nix
+++ b/pkgs/development/python-modules/fsspec/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage rec {
   pname = "fsspec";
-  version = "2023.10.0";
+  version = "2024.2.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     owner = "fsspec";
     repo = "filesystem_spec";
     rev = "refs/tags/${version}";
-    hash = "sha256-cLkCQQbb/AakDSz1NTrVlHh8LdgoqtjX8OPT+Nb1NA4=";
+    hash = "sha256-6ixHyfCPfsuCDGZ2X3szbkfD7QXRPar0zE+2ez0ZyQE=";
   };
 
   propagatedBuildInputs = [
