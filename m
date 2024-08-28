From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.stamina: 24.2.0 -> 24.3.0
Date: Wed, 28 Aug 2024 02:40:15 +0000
Message-ID: <337845.patch.c9b90a1de372@nixpkgs.nixlore.dev>
In-Reply-To: <337845@nixpkgs.nixlore.dev>
References: <337845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337845/commits/c9b90a1de3729bb07c40c5212a297cbe5de070ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stamina/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/stamina/default.nix b/pkgs/development/python-modules/stamina/default.nix
index eb80b58254ad..9597bc549643 100644
--- a/pkgs/development/python-modules/stamina/default.nix
+++ b/pkgs/development/python-modules/stamina/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "stamina";
-  version = "24.2.0";
+  version = "24.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hynek";
     repo = "stamina";
-    rev = version;
-    hash = "sha256-gn8kbLLj+wMPtIwnsOdKDEhBsLApkl3K6mf/bQT3qT8=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-DasubVqKRhX4CRyKyJ3fIA9Rxmy+kGxkW0pDdu8OPPo=";
   };
 
   nativeBuildInputs = [
