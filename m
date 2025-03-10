From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.qtawesome: 1.3.1 -> 1.4.0
Date: Mon, 10 Mar 2025 21:56:01 +0000
Message-ID: <388826.patch.db8ca0969e39@nixpkgs.nixlore.dev>
In-Reply-To: <388826@nixpkgs.nixlore.dev>
References: <388826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388826/commits/db8ca0969e3959af2810faf790872d1ccdca2cb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtawesome/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/qtawesome/default.nix b/pkgs/development/python-modules/qtawesome/default.nix
index f0f83f8b3291..9a3604ceffd5 100644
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
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     description = "Iconic fonts in PyQt and PySide applications";
     mainProgram = "qta-browser";
     homepage = "https://github.com/spyder-ide/qtawesome";
-    changelog = "https://github.com/spyder-ide/qtawesome/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/spyder-ide/qtawesome/blob/${src.tag}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = [ ];
     platforms = platforms.linux; # fails on Darwin
