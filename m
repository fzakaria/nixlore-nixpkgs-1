From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.tokenize-rt: 5.2.0 -> 6.1.0
Date: Fri, 07 Mar 2025 21:20:10 +0000
Message-ID: <388042.patch.fb12b455ed98@nixpkgs.nixlore.dev>
In-Reply-To: <388042@nixpkgs.nixlore.dev>
References: <388042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388042/commits/fb12b455ed988c30372097ce3b315a67f241629e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/asottile/tokenize-rt/compare/v5.2.0...v6.1.0
---
 pkgs/development/python-modules/tokenize-rt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tokenize-rt/default.nix b/pkgs/development/python-modules/tokenize-rt/default.nix
index 1634f7681363..b3e994e26020 100644
--- a/pkgs/development/python-modules/tokenize-rt/default.nix
+++ b/pkgs/development/python-modules/tokenize-rt/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "tokenize-rt";
-  version = "5.2.0";
+  version = "6.1.0";
   pyproject = true;
 
   disabled = isPy27;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "asottile";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-G4Dn6iZLVOovzfEt9eMzp93mTX+bo0tHI5cCbaJLxBQ=";
+    hash = "sha256-7ykczY73KkqR99tYLL/5bgr9bqU444qHs2ONz+ldVyg=";
   };
 
   nativeBuildInputs = [ setuptools ];
