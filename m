From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.socid-extractor: 0.0.26 -> 0.0.27
Date: Sun, 15 Dec 2024 03:01:30 +0000
Message-ID: <365289.patch.9053a71c5acb@nixpkgs.nixlore.dev>
In-Reply-To: <365289@nixpkgs.nixlore.dev>
References: <365289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365289/commits/9053a71c5acb6b61f02241d6771d3a0bb5afd628
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/socid-extractor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/socid-extractor/default.nix b/pkgs/development/python-modules/socid-extractor/default.nix
index 1fd9b67c5a5c..6ce0aecdacf9 100644
--- a/pkgs/development/python-modules/socid-extractor/default.nix
+++ b/pkgs/development/python-modules/socid-extractor/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "socid-extractor";
-  version = "0.0.26";
+  version = "0.0.27";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -18,8 +18,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "soxoj";
     repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-3ht/wlxB40k4n0DTBGAvAl7yPiUIZqAe+ECbtkyMTzk=";
+    tag = "v${version}";
+    hash = "sha256-oiXIxNvedEk+EufYzxhvRr8m+kuQRs0J62Yel5JLenQ=";
   };
 
   propagatedBuildInputs = [
