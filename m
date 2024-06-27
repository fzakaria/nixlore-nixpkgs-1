From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.airtouch5py: 0.2.9 -> 0.2.10
Date: Thu, 27 Jun 2024 09:04:56 +0000
Message-ID: <322858.patch.804c1d0eb64e@nixpkgs.nixlore.dev>
In-Reply-To: <322858@nixpkgs.nixlore.dev>
References: <322858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322858/commits/804c1d0eb64e87091306cae0ba1c4c9e8b9e62b4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danzel/airtouch5py/compare/refs/tags/0.2.9...0.2.10

Changelog: https://github.com/danzel/airtouch5py/releases/tag/0.2.10
---
 pkgs/development/python-modules/airtouch5py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/airtouch5py/default.nix b/pkgs/development/python-modules/airtouch5py/default.nix
index 16fd95e1cc47..a848a97158dd 100644
--- a/pkgs/development/python-modules/airtouch5py/default.nix
+++ b/pkgs/development/python-modules/airtouch5py/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "airtouch5py";
-  version = "0.2.9";
+  version = "0.2.10";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "danzel";
     repo = "airtouch5py";
     rev = "refs/tags/${version}";
-    hash = "sha256-rPx5ZUomuvj/qYGqW52lK0J3OHOR0dWHIkAsnJk2k+Q=";
+    hash = "sha256-8QMyp/Y60V64k1V8Hze5FsgpfHr8ZT1Xj/kQDP7CtjI=";
   };
 
   build-system = [ poetry-core ];
