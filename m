From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.rosbags: 0.10.10 -> 0.10.11
Date: Thu, 12 Jun 2025 17:51:54 +0000
Message-ID: <416210.patch.d600ebaa1bf5@nixpkgs.nixlore.dev>
In-Reply-To: <416210@nixpkgs.nixlore.dev>
References: <416210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416210/commits/d600ebaa1bf51e869909ed42ba1d7cb4df55b5de
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/ternaris/rosbags/-/compare/v0.10.10...v0.10.11

Changelog: https://gitlab.com/ternaris/rosbags/-/blob/v0.10.11/CHANGES.rst
---
 pkgs/development/python-modules/rosbags/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rosbags/default.nix b/pkgs/development/python-modules/rosbags/default.nix
index b847cff2f6cf..7c2a97aeb49f 100644
--- a/pkgs/development/python-modules/rosbags/default.nix
+++ b/pkgs/development/python-modules/rosbags/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "rosbags";
-  version = "0.10.10";
+  version = "0.10.11";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "ternaris";
     repo = "rosbags";
     tag = "v${version}";
-    hash = "sha256-EOuvvC6VTnhZA9M6ZKn0TNjbCm+lXH4/TboDS0hcw1A=";
+    hash = "sha256-uHRmeHwNswZt5q+RSlzjqZiXhH6qYAkf8AufrRNbBtY=";
   };
 
   build-system = [
