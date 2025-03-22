From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.qtawesome: 1.3.1 -> 1.4.0
Date: Sat, 22 Mar 2025 22:27:46 +0000
Message-ID: <392217.patch.774a971d1c56@nixpkgs.nixlore.dev>
In-Reply-To: <392217@nixpkgs.nixlore.dev>
References: <392217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392217/commits/774a971d1c5608f64ba816ea23b83a03c59e73d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/spyder-ide/qtawesome/compare/refs/tags/v1.3.1...v1.4.0

Changelog: https://github.com/spyder-ide/qtawesome/blob/v1.4.0/CHANGELOG.md
---
 pkgs/development/python-modules/qtawesome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qtawesome/default.nix b/pkgs/development/python-modules/qtawesome/default.nix
index f0f83f8b3291..18c6cb6a2544 100644
--- a/pkgs/development/python-modules/qtawesome/default.nix
+++ b/pkgs/development/python-modules/qtawesome/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "qtawesome";
-  version = "1.3.1";
+  version = "1.4.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "spyder-ide";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-dF77vkrEl671fQvsHAX+JY9OmLA29kgAVswY2b3UyTg=";
+    hash = "sha256-VjUlP+5QU9ApD09UNvF48b0gepCUpVO6U6zYaKm0KoE=";
   };
 
   propagatedBuildInputs = [
