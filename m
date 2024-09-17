From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.orbax-checkpoint: 0.6.3 -> 0.6.4
Date: Tue, 17 Sep 2024 20:56:03 +0000
Message-ID: <342636.patch.00dd6265c4c5@nixpkgs.nixlore.dev>
In-Reply-To: <342636@nixpkgs.nixlore.dev>
References: <342636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342636/commits/00dd6265c4c59126eb99f20963f1a3d1befee017
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/orbax/compare/refs/tags/v0.6.3...v0.6.4

Changelog: https://github.com/google/orbax/blob/0.6.4/CHANGELOG.md
---
 pkgs/development/python-modules/orbax-checkpoint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
index 9cfbc560ed43..b9cba25f3e8a 100644
--- a/pkgs/development/python-modules/orbax-checkpoint/default.nix
+++ b/pkgs/development/python-modules/orbax-checkpoint/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage rec {
   pname = "orbax-checkpoint";
-  version = "0.6.3";
+  version = "0.6.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "orbax";
     rev = "refs/tags/v${version}";
-    hash = "sha256-yqccXQGEvxYnWP8rWmRLjjB0pkSEeXBrRvJIwVowUx0=";
+    hash = "sha256-xd75/AKBFUdA6a8sQnCB2rVbHl/Foy4LTb07jnwrTjA=";
   };
 
   sourceRoot = "${src.name}/checkpoint";
