From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pynecil: 1.0.1 -> 2.0.2
Date: Tue, 03 Dec 2024 20:48:03 +0000
Message-ID: <361553.patch.c6c88693275c@nixpkgs.nixlore.dev>
In-Reply-To: <361553@nixpkgs.nixlore.dev>
References: <361553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361553/commits/c6c88693275c8f3f2d7932416d1e8daca46537c4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tr4nt0r/pynecil/compare/refs/tags/v1.0.1...v2.0.2

Changelog: https://github.com/tr4nt0r/pynecil/releases/tag/v2.0.0
           https://github.com/tr4nt0r/pynecil/releases/tag/v2.0.2
---
 pkgs/development/python-modules/pynecil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynecil/default.nix b/pkgs/development/python-modules/pynecil/default.nix
index 1c82eae0f4d1..d5e182f4b541 100644
--- a/pkgs/development/python-modules/pynecil/default.nix
+++ b/pkgs/development/python-modules/pynecil/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pynecil";
-  version = "1.0.1";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tr4nt0r";
     repo = "pynecil";
     rev = "refs/tags/v${version}";
-    hash = "sha256-95tHT3n4QbYkbAnzFZ0PJ8EHNQdjOqONOKma+QcZSD8=";
+    hash = "sha256-JvLHzWFhvttix1BzFM6enrboGLQhgXK82ld55I/iA/s=";
   };
 
   build-system = [
