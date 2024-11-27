From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cashews: 7.3.1 -> 7.3.2
Date: Wed, 27 Nov 2024 20:17:23 +0000
Message-ID: <359660.patch.102f5fb60482@nixpkgs.nixlore.dev>
In-Reply-To: <359660@nixpkgs.nixlore.dev>
References: <359660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359660/commits/102f5fb60482fec201cf875433cfdb5bae9e232c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cashews/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cashews/default.nix b/pkgs/development/python-modules/cashews/default.nix
index 3b9166d70096..2806aaba82ad 100644
--- a/pkgs/development/python-modules/cashews/default.nix
+++ b/pkgs/development/python-modules/cashews/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "cashews";
-  version = "7.3.1";
+  version = "7.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Krukov";
     repo = "cashews";
     rev = "refs/tags/${version}";
-    hash = "sha256-GS6QnWCVUgxj5uiH13jUDvRBadAB0xcZd4pb0+4q6gk=";
+    hash = "sha256-mUF+y3rht4e+3qGwjRadjEU331hOkEZpknDjIlxDSzU=";
   };
 
   build-system = [ setuptools ];
