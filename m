From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.distributed: 2024.10.0 -> 2024.11.2
Date: Fri, 08 Nov 2024 23:27:17 +0000
Message-ID: <354636.patch.c5facb4c7df9@nixpkgs.nixlore.dev>
In-Reply-To: <354636@nixpkgs.nixlore.dev>
References: <354636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354636/commits/c5facb4c7df92a6ca48c416b49a368503e7e2e93
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/dask/distributed/compare/refs/tags/2024.10.0...2024.11.2

Changelog: https://github.com/dask/distributed/releases/tag/2024.11.2
---
 pkgs/development/python-modules/distributed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/distributed/default.nix b/pkgs/development/python-modules/distributed/default.nix
index e652d8276034..4103bf1d0582 100644
--- a/pkgs/development/python-modules/distributed/default.nix
+++ b/pkgs/development/python-modules/distributed/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "distributed";
-  version = "2024.10.0";
+  version = "2024.11.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dask";
     repo = "distributed";
     rev = "refs/tags/${version}";
-    hash = "sha256-pdVqPzz66CueGuha66RTykrLtEGx9i6aScR+NHIYWg0=";
+    hash = "sha256-V+SObUbzrfSI6h5HinyzvffsbcjvXZ8IZss67qIwxKM=";
   };
 
   postPatch = ''
