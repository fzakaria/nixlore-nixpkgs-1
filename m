From: "Vladimir Timofeenko" <id@vtimofeenko.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snowflake-cli: 3.5.0 -> 3.7.1
Date: Sun, 27 Apr 2025 22:46:53 +0000
Message-ID: <402389.patch.d0418d56892c@nixpkgs.nixlore.dev>
In-Reply-To: <402389@nixpkgs.nixlore.dev>
References: <402389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402389/commits/d0418d56892c41b6200ea388a19fa592ce8982c5
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snowflake-cli/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
index 53f70daea505..6af180f01cc4 100644
--- a/pkgs/by-name/sn/snowflake-cli/package.nix
+++ b/pkgs/by-name/sn/snowflake-cli/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "snowflake-cli";
-  version = "3.5.0";
+  version = "3.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snowflakedb";
     repo = "snowflake-cli";
     tag = "v${version}";
-    hash = "sha256-iEvgvz6EBPzfOLe60QQi1S3FIyFWYFVn8slWEpIusAI=";
+    hash = "sha256-UhxjyXG2FQFhzhGjnmWSZr1LiW2/RHFvIAbvJP0I7oc=";
   };
 
   build-system = with python3Packages; [
@@ -49,6 +49,7 @@ python3Packages.buildPythonApplication rec {
     pytest-randomly
     pytest-factoryboy
     pytest-xdist
+    pytest-httpserver
   ];
 
   pytestFlagsArray = [
