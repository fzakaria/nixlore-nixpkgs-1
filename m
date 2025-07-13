From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.canonical-sphinx-extensions: 0.0.27 -> 0.0.33
Date: Sun, 13 Jul 2025 10:16:55 +0000
Message-ID: <424797.patch.557b4d3a6d75@nixpkgs.nixlore.dev>
In-Reply-To: <424797@nixpkgs.nixlore.dev>
References: <424797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424797/commits/557b4d3a6d75f70dafdaa49338b8b41bde3886fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/canonical-sphinx-extensions/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/canonical-sphinx-extensions/default.nix b/pkgs/development/python-modules/canonical-sphinx-extensions/default.nix
index 1ad27acb2833..5b21f67f9b17 100644
--- a/pkgs/development/python-modules/canonical-sphinx-extensions/default.nix
+++ b/pkgs/development/python-modules/canonical-sphinx-extensions/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "canonical-sphinx-extensions";
-  version = "0.0.27";
+  version = "0.0.33";
   pyproject = true;
 
   src = fetchPypi {
     pname = "canonical_sphinx_extensions";
     inherit version;
-    hash = "sha256-ZorSmn+PAVS8xO7X3zk6u3W7pn3JB9w0PhFAXzv6l78=";
+    hash = "sha256-Rb4FK1e0pb+fub58Fq61i3kMhRm/nekHNr91zft8iJY=";
   };
 
   build-system = [
