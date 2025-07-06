From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.certipy-ad: 5.0.2 -> 5.0.3
Date: Sun, 06 Jul 2025 22:36:56 +0000
Message-ID: <423040.patch.7686c5b13434@nixpkgs.nixlore.dev>
In-Reply-To: <423040@nixpkgs.nixlore.dev>
References: <423040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423040/commits/7686c5b13434b376668d9464793dc9013d1d21f0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ly4k/Certipy/compare/refs/tags/5.0.2...refs/tags/5.0.3

Changelog: https://github.com/ly4k/Certipy/releases/tag/5.0.3
---
 pkgs/development/python-modules/certipy-ad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/certipy-ad/default.nix b/pkgs/development/python-modules/certipy-ad/default.nix
index 89382569715c..a384399b0d9e 100644
--- a/pkgs/development/python-modules/certipy-ad/default.nix
+++ b/pkgs/development/python-modules/certipy-ad/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "certipy-ad";
-  version = "5.0.2";
+  version = "5.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ly4k";
     repo = "Certipy";
     tag = version;
-    hash = "sha256-riFhpB8AMDewz7s4d7jKwmezTHFHJrenC3pWKzfAk6Q=";
+    hash = "sha256-rS2d7jYHzmb2x6wKJizKrkna2xKrTAGwpSANnmbU16I=";
   };
 
   pythonRelaxDeps = [
