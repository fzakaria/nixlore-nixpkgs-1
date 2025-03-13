From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.strawberry-django: 0.56.0 -> 0.57.0
Date: Thu, 13 Mar 2025 10:29:41 +0000
Message-ID: <389477.patch.fade5cf3ea7e@nixpkgs.nixlore.dev>
In-Reply-To: <389477@nixpkgs.nixlore.dev>
References: <389477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389477/commits/fade5cf3ea7e01c8bb4b8c776dbc1d915f1ce5b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/strawberry-django/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/strawberry-django/default.nix b/pkgs/development/python-modules/strawberry-django/default.nix
index 1c44e7018f77..fe27ac73fbe8 100644
--- a/pkgs/development/python-modules/strawberry-django/default.nix
+++ b/pkgs/development/python-modules/strawberry-django/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "strawberry-django";
-  version = "0.56.0";
+  version = "0.57.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strawberry-graphql";
     repo = "strawberry-django";
     tag = "v${version}";
-    hash = "sha256-X0pbvC0+RCc2HLt/StN6AE7+kEv/9bywvLzuL3FKOhU=";
+    hash = "sha256-AObSY5BkzK+uxKo4NIPN7GgFt/yxFyqxHz3j/wexziI=";
   };
 
   build-system = [
