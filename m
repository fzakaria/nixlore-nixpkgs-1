From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.keras: 3.9.0 -> 3.9.1
Date: Fri, 28 Mar 2025 21:49:35 +0000
Message-ID: <394120.patch.ec32280b4d39@nixpkgs.nixlore.dev>
In-Reply-To: <394120@nixpkgs.nixlore.dev>
References: <394120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394120/commits/ec32280b4d39c089369d843bdeda9fb47e447bec
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/keras-team/keras/compare/refs/tags/v3.9.0...v3.9.1

Changelog: https://github.com/keras-team/keras/releases/tag/v3.9.1
---
 pkgs/development/python-modules/keras/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index 61713c18972b..9108d76138a5 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -36,14 +35,14 @@
 
 buildPythonPackage rec {
   pname = "keras";
-  version = "3.9.0";
+  version = "3.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "keras-team";
     repo = "keras";
     tag = "v${version}";
-    hash = "sha256-T1QY1GwE0X5ARtAueB6kF310kTaeOA+8Obdzx0NrOUs=";
+    hash = "sha256-e4jHa+/HAe+bKUngcdF6zpI6+l7NvnjCEtNCAA5QHCo=";
   };
 
   build-system = [
