From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyannote-pipeline: format with nixfmt
Date: Sun, 12 May 2024 18:24:05 +0000
Message-ID: <311135.patch.d17ed378edca@nixpkgs.nixlore.dev>
In-Reply-To: <311135@nixpkgs.nixlore.dev>
References: <311135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311135/commits/d17ed378edcafe028dc6e21ffe3176ab93f0d33c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyannote-pipeline/default.nix             | 29 ++++++++++---------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/pyannote-pipeline/default.nix b/pkgs/development/python-modules/pyannote-pipeline/default.nix
index 7db9f7861d81..0b85c50474d5 100644
--- a/pkgs/development/python-modules/pyannote-pipeline/default.nix
+++ b/pkgs/development/python-modules/pyannote-pipeline/default.nix
@@ -1,16 +1,17 @@
-{ lib
-, buildPythonPackage
-, docopt
-, fetchFromGitHub
-, filelock
-, optuna
-, pyannote-core
-, pyannote-database
-, pyyaml
-, scikit-learn
-, setuptools
-, tqdm
-, versioneer
+{
+  lib,
+  buildPythonPackage,
+  docopt,
+  fetchFromGitHub,
+  filelock,
+  optuna,
+  pyannote-core,
+  pyannote-database,
+  pyyaml,
+  scikit-learn,
+  setuptools,
+  tqdm,
+  versioneer,
 }:
 
 buildPythonPackage rec {
@@ -29,7 +30,7 @@ buildPythonPackage rec {
     # Remove vendorized versioeer.py
     rm versioneer.py
   '';
-  
+
   build-system = [
     setuptools
     versioneer
