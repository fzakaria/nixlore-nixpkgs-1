From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/32] python312Packages.mypy-boto3-gamelift: 1.38.0 -> 1.38.43
Date: Thu, 19 Jun 2025 18:29:48 +0000
Message-ID: <418225.patch.11c50793ea8f@nixpkgs.nixlore.dev>
In-Reply-To: <418225@nixpkgs.nixlore.dev>
References: <418225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418225/commits/11c50793ea8fda48bbe98e7023c7b31ca8c481d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index cedd75ce2dd2..33e25dfc80dc 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -562,8 +562,8 @@ rec {
       "sha256-FDY4Pu4hnQITnr7ykyevqUbmqJhR28Pa6XScx0A045Y=";
 
   mypy-boto3-gamelift =
-    buildMypyBoto3Package "gamelift" "1.38.0"
-      "sha256-5b65h5uXhHrRjL8uuEntAePWyv5j2WMjxjRiMkNtgfo=";
+    buildMypyBoto3Package "gamelift" "1.38.43"
+      "sha256-/Tzetbmspbvi9Wxl3vEiJoZ1EsABdLWp2CcJjjWYkd0=";
 
   mypy-boto3-glacier =
     buildMypyBoto3Package "glacier" "1.38.0"
