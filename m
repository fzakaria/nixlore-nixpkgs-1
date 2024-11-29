From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pynecil: 0.2.1 -> 1.0.1
Date: Fri, 29 Nov 2024 20:15:27 +0000
Message-ID: <360217.patch.63c36f819ca3@nixpkgs.nixlore.dev>
In-Reply-To: <360217@nixpkgs.nixlore.dev>
References: <360217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360217/commits/63c36f819ca3d7b49ea7bc4dde01c4c61ee24e89
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tr4nt0r/pynecil/compare/refs/tags/v0.2.1...v1.0.1

Changelog: https://github.com/tr4nt0r/pynecil/releases/tag/v0.3.0
           https://github.com/tr4nt0r/pynecil/releases/tag/v0.3.1
           https://github.com/tr4nt0r/pynecil/releases/tag/v1.0.1
---
 pkgs/development/python-modules/pynecil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynecil/default.nix b/pkgs/development/python-modules/pynecil/default.nix
index 70a5a432af1a..1c82eae0f4d1 100644
--- a/pkgs/development/python-modules/pynecil/default.nix
+++ b/pkgs/development/python-modules/pynecil/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pynecil";
-  version = "0.2.1";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tr4nt0r";
     repo = "pynecil";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ZltGA3O6DDOiOddKHMalqmOYrp3IbhAGN7wGfPBP2aA=";
+    hash = "sha256-95tHT3n4QbYkbAnzFZ0PJ8EHNQdjOqONOKma+QcZSD8=";
   };
 
   build-system = [
