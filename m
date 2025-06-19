From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/32] python312Packages.mypy-boto3-s3: 1.38.39 -> 1.38.44
Date: Thu, 19 Jun 2025 18:29:52 +0000
Message-ID: <418225.patch.4c93f1e07e9a@nixpkgs.nixlore.dev>
In-Reply-To: <418225@nixpkgs.nixlore.dev>
References: <418225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418225/commits/4c93f1e07e9a1fb342538b33e839067f071bf2ba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c6bc40d275f5..9dfc16af37d5 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1162,8 +1162,8 @@ rec {
       "sha256-gBkjxkSmaolRcBzYEbUwRvaZpEcPSD4cmfx/mi7VPM4=";
 
   mypy-boto3-s3 =
-    buildMypyBoto3Package "s3" "1.38.39"
-      "sha256-snLRybNZAX6nxdebRhC6k+kfVXrQHaDW4wK9e3gE9zs=";
+    buildMypyBoto3Package "s3" "1.38.44"
+      "sha256-6s8VyRZOVuy4anYVKttBTPj38itGzYCoQ/a370GhzY8=";
 
   mypy-boto3-s3control =
     buildMypyBoto3Package "s3control" "1.38.14"
