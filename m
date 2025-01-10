From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.mypy-boto3-fms: 1.35.93 -> 1.35.96
Date: Fri, 10 Jan 2025 08:41:42 +0000
Message-ID: <372598.patch.d018929d2ee0@nixpkgs.nixlore.dev>
In-Reply-To: <372598@nixpkgs.nixlore.dev>
References: <372598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372598/commits/d018929d2ee0e446aabb4087217de98a14ed7777
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c9a35ddcf6b3..de95bf450f24 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -542,8 +542,8 @@ rec {
       "sha256-jBVQYYUjnU8wbXW3XFSFCb/gnDOqkTgiAx8NCHN82tM=";
 
   mypy-boto3-fms =
-    buildMypyBoto3Package "fms" "1.35.93"
-      "sha256-V6LNqtede9jv8nsF8FYfTAAC0S9qapucnbG521nPyYM=";
+    buildMypyBoto3Package "fms" "1.35.96"
+      "sha256-IFNzmyaKRvoQ+afX1Oy9ZPXiIQqzR3M3NpbCArEhXkI=";
 
   mypy-boto3-forecast =
     buildMypyBoto3Package "forecast" "1.35.93"
