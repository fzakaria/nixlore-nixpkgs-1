From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.mypy-boto3-detective: 1.36.0 -> 1.36.2
Date: Sat, 18 Jan 2025 08:17:22 +0000
Message-ID: <374738.patch.d1d605489c36@nixpkgs.nixlore.dev>
In-Reply-To: <374738@nixpkgs.nixlore.dev>
References: <374738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374738/commits/d1d605489c36b82c131d5059a24ee13259114d4a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c70ce08f1362..4c612021124b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -390,8 +390,8 @@ rec {
       "sha256-UkuWWk99OTXMMhYMuAby9rbJjlhYBI0WwA9clnz4U9A=";
 
   mypy-boto3-detective =
-    buildMypyBoto3Package "detective" "1.36.0"
-      "sha256-qumyLsWuOFuwiBK1XN558ag8LlEA5jfHofy5dKK+Gbw=";
+    buildMypyBoto3Package "detective" "1.36.2"
+      "sha256-91C7CVfMmGvvfm4GdnDuWzSXi1sDsL5qj8YLC17loiI=";
 
   mypy-boto3-devicefarm =
     buildMypyBoto3Package "devicefarm" "1.36.0"
