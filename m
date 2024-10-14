From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.testcontainers: 4.8.1 -> 4.8.2
Date: Mon, 14 Oct 2024 06:45:52 +0000
Message-ID: <348462.patch.46f26360f65f@nixpkgs.nixlore.dev>
In-Reply-To: <348462@nixpkgs.nixlore.dev>
References: <348462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348462/commits/46f26360f65f00dabf5bf33d16a38f330ebd945b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/testcontainers/testcontainers-python/compare/refs/tags/testcontainers-v4.8.1...testcontainers-v4.8.2

Changelog: https://github.com/testcontainers/testcontainers-python/releases/tag/testcontainers-v4.8.2
---
 pkgs/development/python-modules/testcontainers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/testcontainers/default.nix b/pkgs/development/python-modules/testcontainers/default.nix
index e1ef6e67796a..73cd3f3dcbfc 100644
--- a/pkgs/development/python-modules/testcontainers/default.nix
+++ b/pkgs/development/python-modules/testcontainers/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "testcontainers";
-  version = "4.8.1";
+  version = "4.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "testcontainers";
     repo = "testcontainers-python";
     rev = "refs/tags/testcontainers-v${version}";
-    hash = "sha256-UCT0AmpDWMiAeRuW4BadZl4cJFCQPDogHOSkTYi/tqM=";
+    hash = "sha256-cfvhTNUadx7zRmDPAv9Djsx+jWgBIAf9dMmwop/8oa0=";
   };
 
   postPatch = ''
