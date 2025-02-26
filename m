From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.justext: 3.0.1 -> 3.0.2
Date: Wed, 26 Feb 2025 04:59:39 +0000
Message-ID: <385171.patch.d17e7f593c8a@nixpkgs.nixlore.dev>
In-Reply-To: <385171@nixpkgs.nixlore.dev>
References: <385171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385171/commits/d17e7f593c8aee6297591d05a47980cb0a9d9a74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/justext/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/justext/default.nix b/pkgs/development/python-modules/justext/default.nix
index a505a2b018b2..3b3d9abbe6a1 100644
--- a/pkgs/development/python-modules/justext/default.nix
+++ b/pkgs/development/python-modules/justext/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "justext";
-  version = "3.0.1";
+  version = "3.0.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "miso-belica";
     repo = "jusText";
     tag = "v${version}";
-    hash = "sha256-9i7hzCK/ijh8xw9l2ZbVhVj5IBf0WD/49/R1tSWgqrQ=";
+    hash = "sha256-/7wp41jz/5nUFqZNg4O7yF2+eE+awAEXp6dhD+Loc0U=";
   };
 
   propagatedBuildInputs = [
@@ -35,7 +35,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Heuristic based boilerplate removal tool";
     homepage = "https://github.com/miso-belica/jusText";
-    changelog = "https://github.com/miso-belica/jusText/blob/v${version}/CHANGELOG.rst";
+    changelog = "https://github.com/miso-belica/jusText/blob/${src.tag}/CHANGELOG.rst";
     license = licenses.bsd2;
     maintainers = with maintainers; [ jokatzke ];
   };
