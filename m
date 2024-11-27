From: "hlad" <hladma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tandoor-recipes: 1.5.19 -> 1.5.24
Date: Wed, 27 Nov 2024 15:31:39 +0000
Message-ID: <359601.patch.d70fb851bda9@nixpkgs.nixlore.dev>
In-Reply-To: <359601@nixpkgs.nixlore.dev>
References: <359601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359601/commits/d70fb851bda9d608525a60ea28b2c1acd4124564
X-GitHub-Login: hlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tandoor-recipes/common.nix  | 6 +++---
 pkgs/applications/misc/tandoor-recipes/default.nix | 3 ++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/tandoor-recipes/common.nix b/pkgs/applications/misc/tandoor-recipes/common.nix
index 9d177a87d904..cb6b198910d4 100644
--- a/pkgs/applications/misc/tandoor-recipes/common.nix
+++ b/pkgs/applications/misc/tandoor-recipes/common.nix
@@ -1,15 +1,15 @@
 { lib, fetchFromGitHub }:
 rec {
-  version = "1.5.19";
+  version = "1.5.24";
 
   src = fetchFromGitHub {
     owner = "TandoorRecipes";
     repo = "recipes";
     rev = version;
-    hash = "sha256-HsBy2HzxBpnwh2RqFQJG0HYReWI0a7E7KsJ5TD+GokY=";
+    hash = "sha256-E6mpt4blt3fzaKJMqmCm5qUEE7XHgCJBHVOjV0rI4FA=";
   };
 
-  yarnHash = "sha256-BnOw9QRXRRoM+CW6OGbjWhLo4h6JX3ZR1kJd8Z/w02M=";
+  yarnHash = "sha256-lU8QrTkI32XOHefIkj/0fa2UKhuZpQIT1wyweQnzXmQ=";
 
   meta = with lib; {
     homepage = "https://tandoor.dev/";
diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
index b6d99325f120..c2595600ac2b 100644
--- a/pkgs/applications/misc/tandoor-recipes/default.nix
+++ b/pkgs/applications/misc/tandoor-recipes/default.nix
@@ -97,9 +97,10 @@ python.pkgs.pythonPackages.buildPythonPackage rec {
     psycopg2
     pyppeteer
     python-dotenv
-    pytube
+    pytubefix
     pyyaml
     recipe-scrapers
+    redis
     requests
     six
     uritemplate
