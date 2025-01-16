From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python312Packages.mypy-boto3-location: 1.35.93 -> 1.36.0
Date: Thu, 16 Jan 2025 09:07:47 +0000
Message-ID: <374262.patch.9cea4f590929@nixpkgs.nixlore.dev>
In-Reply-To: <374262@nixpkgs.nixlore.dev>
References: <374262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374262/commits/9cea4f59092992f7c5974af047ccdf033d1543e1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ac313c265fd2..2550df1832d4 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -806,8 +806,8 @@ rec {
       "sha256-B5g8npQEKgGCqRutUoXluP7EDsZ8nGIykgOXD9XtQL0=";
 
   mypy-boto3-location =
-    buildMypyBoto3Package "location" "1.35.93"
-      "sha256-qTy3TrRLg8hDgPBb4YXpvaWcZu8o7QNUS4iM3KCc9Ow=";
+    buildMypyBoto3Package "location" "1.36.0"
+      "sha256-o9JdUCLxWhgzAmsv89/5FSVBDeNQMrk55mWYrqA7r58=";
 
   mypy-boto3-logs =
     buildMypyBoto3Package "logs" "1.35.93"
