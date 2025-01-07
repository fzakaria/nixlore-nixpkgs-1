From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python312Packages.mypy-boto3-fsx: 1.35.72 -> 1.35.93
Date: Tue, 07 Jan 2025 08:44:32 +0000
Message-ID: <371726.patch.8ff881d3bd7e@nixpkgs.nixlore.dev>
In-Reply-To: <371726@nixpkgs.nixlore.dev>
References: <371726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371726/commits/8ff881d3bd7ee1b3894d2c0304126450eeb43c1d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index d7d86b0e8f8d..ff43216bc106 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -558,8 +558,8 @@ rec {
       "sha256-50OikIHDj1ehdSVQAdzhKz+EzS1E1AeyIM/cXd5/XXg=";
 
   mypy-boto3-fsx =
-    buildMypyBoto3Package "fsx" "1.35.72"
-      "sha256-J2Vkx1tNMM+0GBKAQD1HWFN6jmJwY+XkghmKgP21NP0=";
+    buildMypyBoto3Package "fsx" "1.35.93"
+      "sha256-NlmJgjTeCSSoQByq4vF2/4zuZ+4L6SQ8ORV0LtzNwq8=";
 
   mypy-boto3-gamelift =
     buildMypyBoto3Package "gamelift" "1.35.91"
