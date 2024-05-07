From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/70] python312Packages.dissect: add dissect-archive
Date: Tue, 07 May 2024 22:21:18 +0000
Message-ID: <309958.patch.4949c6335032@nixpkgs.nixlore.dev>
In-Reply-To: <309958@nixpkgs.nixlore.dev>
References: <309958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309958/commits/4949c6335032d8735289ed1878a49b35b99e3d2b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dissect/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dissect/default.nix b/pkgs/development/python-modules/dissect/default.nix
index 7f0300a63aa0..a239e377e89e 100644
--- a/pkgs/development/python-modules/dissect/default.nix
+++ b/pkgs/development/python-modules/dissect/default.nix
@@ -1,5 +1,6 @@
 { lib
 , buildPythonPackage
+, dissect-archive
 , dissect-btrfs
 , dissect-cim
 , dissect-clfs
@@ -56,6 +57,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    dissect-archive
     dissect-btrfs
     dissect-cim
     dissect-clfs
