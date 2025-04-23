From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python312Packages.mypy-boto3-elastictranscoder: 1.37.0 -> 1.38.0
Date: Wed, 23 Apr 2025 07:24:38 +0000
Message-ID: <401049.patch.20ab07162f1a@nixpkgs.nixlore.dev>
In-Reply-To: <401049@nixpkgs.nixlore.dev>
References: <401049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401049/commits/20ab07162f1ac5c000d0cd8752a96c3813ef1670
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index d263b2e5e208..890ea927836e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -486,8 +486,8 @@ rec {
       "sha256-oqjyD+OlTHxrUenbecGYt8GjXHoip07zsgbb+siCUqw=";
 
   mypy-boto3-elastictranscoder =
-    buildMypyBoto3Package "elastictranscoder" "1.37.0"
-      "sha256-h1hUoDGwVC3shOU236Z7GvphwsFnm+6lVMVYz7hjadM=";
+    buildMypyBoto3Package "elastictranscoder" "1.38.0"
+      "sha256-RhnEiyQBYzORnzvPZH6UCfZa6zPf82P+9AovEeff9GM=";
 
   mypy-boto3-elb =
     buildMypyBoto3Package "elb" "1.37.0"
