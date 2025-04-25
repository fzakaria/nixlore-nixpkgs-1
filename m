From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pytorch-lightning: 2.5.1 -> 2.5.1.post0
Date: Fri, 25 Apr 2025 21:00:17 +0000
Message-ID: <401885.patch.f0f872db5c4b@nixpkgs.nixlore.dev>
In-Reply-To: <401885@nixpkgs.nixlore.dev>
References: <401885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401885/commits/f0f872db5c4b54d474f5ec0817f05f7d7a63bdc2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Lightning-AI/pytorch-lightning/compare/refs/tags/2.5.1...refs/tags/2.5.1.post0

Changelog: https://github.com/Lightning-AI/pytorch-lightning/releases/tag/2.5.1.post0
---
 pkgs/development/python-modules/pytorch-lightning/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytorch-lightning/default.nix b/pkgs/development/python-modules/pytorch-lightning/default.nix
index b9cde02359f8..62d8ca498643 100644
--- a/pkgs/development/python-modules/pytorch-lightning/default.nix
+++ b/pkgs/development/python-modules/pytorch-lightning/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "pytorch-lightning";
-  version = "2.5.1";
+  version = "2.5.1.post0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Lightning-AI";
     repo = "pytorch-lightning";
     tag = version;
-    hash = "sha256-vGs+byt+/9tIMNYc2VmyN5vhj21ZFnaYsg4v2zeKzEM=";
+    hash = "sha256-Vp9RpoyqHiMw3BchmenXgfmmm95uIjuhkhyq1ZrBiiI=";
   };
 
   preConfigure = ''
