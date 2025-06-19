From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/32] python312Packages.mypy-boto3-textract: 1.38.0 -> 1.38.44
Date: Thu, 19 Jun 2025 18:29:55 +0000
Message-ID: <418225.patch.0415ef61934a@nixpkgs.nixlore.dev>
In-Reply-To: <418225@nixpkgs.nixlore.dev>
References: <418225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418225/commits/0415ef61934a69130e608e087acb092338117b06
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c71f06790dfa..d597f22688f2 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1350,8 +1350,8 @@ rec {
       "sha256-demumYyUtBHj8Gzmml5374UxOLyWVMa71rN3pq55hDc=";
 
   mypy-boto3-textract =
-    buildMypyBoto3Package "textract" "1.38.0"
-      "sha256-rfDZLT1heNBkjv4jrZSrhFV29TxEVfhOYmcZRzU4lx0=";
+    buildMypyBoto3Package "textract" "1.38.44"
+      "sha256-0ptHkOSITJbSVlDKmH7L0ov7VysxhQEwHS5tl7TMLEY=";
 
   mypy-boto3-timestream-query =
     buildMypyBoto3Package "timestream-query" "1.38.10"
