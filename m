From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pandoc-latex-environment: fix build
Date: Wed, 19 Mar 2025 09:34:20 +0000
Message-ID: <391233.patch.5b80ba9bf975@nixpkgs.nixlore.dev>
In-Reply-To: <391233@nixpkgs.nixlore.dev>
References: <391233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391233/commits/5b80ba9bf975efae52686cad6ce49d810f901b77
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pandoc-latex-environment/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pandoc-latex-environment/default.nix b/pkgs/development/python-modules/pandoc-latex-environment/default.nix
index ec5066c1a2d8..44b35521fe4e 100644
--- a/pkgs/development/python-modules/pandoc-latex-environment/default.nix
+++ b/pkgs/development/python-modules/pandoc-latex-environment/default.nix
@@ -2,8 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
-  poetry-dynamic-versioning,
+  hatchling,
+  hatch-vcs,
   panflute,
   pytestCheckHook,
   pandoc,
@@ -22,8 +22,8 @@ buildPythonPackage rec {
   };
 
   build-system = [
-    poetry-core
-    poetry-dynamic-versioning
+    hatchling
+    hatch-vcs
   ];
   dependencies = [ panflute ];
 
