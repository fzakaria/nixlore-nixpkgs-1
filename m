From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.survey: 5.4.0 -> 5.4.1
Date: Sun, 20 Oct 2024 16:06:18 +0000
Message-ID: <350046.patch.f7c1c3582ba8@nixpkgs.nixlore.dev>
In-Reply-To: <350046@nixpkgs.nixlore.dev>
References: <350046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350046/commits/f7c1c3582ba8d1b7d0a76b034113ab7286d2e037
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/survey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/survey/default.nix b/pkgs/development/python-modules/survey/default.nix
index f0ff72b8b785..155c04b03221 100644
--- a/pkgs/development/python-modules/survey/default.nix
+++ b/pkgs/development/python-modules/survey/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "survey";
-  version = "5.4.0";
+  version = "5.4.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-JT0tcNBReNdfbZrwSgv0OFcBz9Hp1N5JF4nP9oXfTJs=";
+    hash = "sha256-i6l1elywi37J+RZR9kv2JFsty/g1N0iiE9ZUOdKuqKY=";
   };
 
   build-system = [
