From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.bump-my-version: 1.0.2 -> 1.1.2
Date: Wed, 16 Apr 2025 07:34:36 +0000
Message-ID: <399097.patch.cebb49109901@nixpkgs.nixlore.dev>
In-Reply-To: <399097@nixpkgs.nixlore.dev>
References: <399097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399097/commits/cebb491099014391e83f0da124edea02c182bced
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/callowayproject/bump-my-version/compare/refs/tags/1.0.2...refs/tags/1.1.2

Changelog: https://github.com/callowayproject/bump-my-version/tag/1.1.2
---
 pkgs/development/python-modules/bump-my-version/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bump-my-version/default.nix b/pkgs/development/python-modules/bump-my-version/default.nix
index afed2a855c33..6512250417fb 100644
--- a/pkgs/development/python-modules/bump-my-version/default.nix
+++ b/pkgs/development/python-modules/bump-my-version/default.nix
@@ -19,6 +19,7 @@
   wcmatch,
 
   # test
+  mercurial,
   gitMinimal,
   freezegun,
   pre-commit,
@@ -31,14 +32,14 @@
 
 buildPythonPackage rec {
   pname = "bump-my-version";
-  version = "1.0.2";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "callowayproject";
     repo = "bump-my-version";
     tag = version;
-    hash = "sha256-V5eFh2ne7ivtTH46QAxG0YPE0JN/W7Dt2fbf085hBVM=";
+    hash = "sha256-O7Ihw2AKJyOmBLReNI6TP5K3HgOFDuK1/9lN3d3/SrQ=";
   };
 
   build-system = [
@@ -66,6 +67,7 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    mercurial
     gitMinimal
     freezegun
     pre-commit
