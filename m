From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gql: 3.5.0 -> 3.5.3
Date: Sat, 24 May 2025 10:47:23 +0000
Message-ID: <410477.patch.b96dd19d7a5f@nixpkgs.nixlore.dev>
In-Reply-To: <410477@nixpkgs.nixlore.dev>
References: <410477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410477/commits/b96dd19d7a5f90ffb5bd3170e3c50757384ea096
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gql/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gql/default.nix b/pkgs/development/python-modules/gql/default.nix
index 7cb89529dbb1..930198e1b3ca 100644
--- a/pkgs/development/python-modules/gql/default.nix
+++ b/pkgs/development/python-modules/gql/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage rec {
   pname = "gql";
-  version = "3.5.0";
+  version = "3.5.3";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     owner = "graphql-python";
     repo = "gql";
     tag = "v${version}";
-    hash = "sha256-jm0X+X8gQyQYn03gT14bdr79+Wd5KL9ryvrU/0VUtEU=";
+    hash = "sha256-0mVMhJHlF6EZ3D9fuNrzkoHm9vIAKxbuajmUs1JL0HY=";
   };
 
   postPatch = ''
@@ -118,7 +118,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "GraphQL client in Python";
     homepage = "https://github.com/graphql-python/gql";
-    changelog = "https://github.com/graphql-python/gql/releases/tag/v${version}";
+    changelog = "https://github.com/graphql-python/gql/releases/tag/${src.tag}";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
     mainProgram = "gql-cli";
