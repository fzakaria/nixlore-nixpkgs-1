From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytask: 0.5.1 -> 0.5.2
Date: Wed, 25 Dec 2024 14:45:06 +0000
Message-ID: <368135.patch.e6a2ac9fdc0b@nixpkgs.nixlore.dev>
In-Reply-To: <368135@nixpkgs.nixlore.dev>
References: <368135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368135/commits/e6a2ac9fdc0b04afae5bd78ce8dc7a46b5d06636
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytask/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytask/default.nix b/pkgs/development/python-modules/pytask/default.nix
index 260b9634b311..17336a59d6b9 100644
--- a/pkgs/development/python-modules/pytask/default.nix
+++ b/pkgs/development/python-modules/pytask/default.nix
@@ -25,15 +25,15 @@
 }:
 buildPythonPackage rec {
   pname = "pytask";
-  version = "0.5.1";
+  version = "0.5.2";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "pytask-dev";
     repo = "pytask";
-    rev = "v${version}";
-    hash = "sha256-b+sS+l0Rp5bb8Dh6UBv3xHYTYKFp3dD5AuLqxB3n6Go=";
+    tag = "v${version}";
+    hash = "sha256-YJouWQ9Edj27nD72m7EDSH9TXcrsu6X+pGDo5fgGU5U=";
   };
 
   build-system = [
