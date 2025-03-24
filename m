From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python313Packages.reflex: 0.7.4 -> 0.7.5
Date: Mon, 24 Mar 2025 22:10:21 +0000
Message-ID: <392890.patch.8f1d307f9116@nixpkgs.nixlore.dev>
In-Reply-To: <392890@nixpkgs.nixlore.dev>
References: <392890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392890/commits/8f1d307f91161dab45f8063a86dc4a08a9b433ff
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/reflex-dev/reflex/compare/refs/tags/v0.7.4...v0.7.5

Changelog: https://github.com/reflex-dev/reflex/releases/tag/v0.7.5
---
 pkgs/development/python-modules/reflex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index 9b5a31324fdd..07ed325d19ec 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -50,14 +50,14 @@
 
 buildPythonPackage rec {
   pname = "reflex";
-  version = "0.7.4";
+  version = "0.7.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "reflex-dev";
     repo = "reflex";
     tag = "v${version}";
-    hash = "sha256-Ra7XFa86sZ18xXjfJ4COiIl7MDqz87MPLRws+kGEfKk=";
+    hash = "sha256-uHlLItjONHGnuE4t2UOcVRYxcDDbRldUwHd8mPn7JfY=";
   };
 
   pythonRelaxDeps = [
