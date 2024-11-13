From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pynvim: 0.5.1 -> 0.5.2
Date: Wed, 13 Nov 2024 12:49:40 +0000
Message-ID: <355660.patch.2134e3f19d7c@nixpkgs.nixlore.dev>
In-Reply-To: <355660@nixpkgs.nixlore.dev>
References: <355660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355660/commits/2134e3f19d7cba6dbfd2618034375940a25ef1c2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/neovim/pynvim/compare/refs/tags/0.5.1...0.5.2

Changelog: https://github.com/neovim/pynvim/releases/tag/0.5.2
---
 pkgs/development/python-modules/pynvim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynvim/default.nix b/pkgs/development/python-modules/pynvim/default.nix
index 5a2ff7cd0cd9..3897b971e32c 100644
--- a/pkgs/development/python-modules/pynvim/default.nix
+++ b/pkgs/development/python-modules/pynvim/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pynvim";
-  version = "0.5.1";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "neovim";
     repo = "pynvim";
     rev = "refs/tags/${version}";
-    hash = "sha256-YVAWu+i2pElq8OhibSqh9ogk+xWDRCZT4niDF/oMnzY=";
+    hash = "sha256-/frugwYPS4rS4L6BRsmNb5pJI8xfLJvbr+PyOLx25a4=";
   };
 
   build-system = [ setuptools ];
