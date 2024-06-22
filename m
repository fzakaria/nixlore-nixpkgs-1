From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.hdate: 0.10.9 -> 0.10.11
Date: Sat, 22 Jun 2024 07:19:33 +0000
Message-ID: <321688.patch.145201c20c9c@nixpkgs.nixlore.dev>
In-Reply-To: <321688@nixpkgs.nixlore.dev>
References: <321688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321688/commits/145201c20c9c0c935dbf7aa6a2e696ebe0f8faa3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-libhdate/py-libhdate/compare/refs/tags/v0.10.9...v0.10.11

Changelog: https://github.com/py-libhdate/py-libhdate/releases/tag/v0.10.11
---
 pkgs/development/python-modules/hdate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hdate/default.nix b/pkgs/development/python-modules/hdate/default.nix
index 214aa83fbbc0..c6b9bbcde847 100644
--- a/pkgs/development/python-modules/hdate/default.nix
+++ b/pkgs/development/python-modules/hdate/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "hdate";
-  version = "0.10.9";
+  version = "0.10.11";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "py-libhdate";
     repo = "py-libhdate";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Cni8GegB8GAhtIKKCgSn3QavE/Gi9Rcm9v0grToMyq4=";
+    hash = "sha256-HmdXTvtNiIE2XPFhqs7WpcceEQU7F7RsLFp6/+63yDw=";
   };
 
   pythonRelaxDeps = [
