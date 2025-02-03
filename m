From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] molbar: 1.1.1 -> 1.1.3
Date: Mon, 03 Feb 2025 09:56:41 +0000
Message-ID: <379061.patch.5bf7525925e5@nixpkgs.nixlore.dev>
In-Reply-To: <379061@nixpkgs.nixlore.dev>
References: <379061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379061/commits/5bf7525925e51bb7f5f074bc2f494ea594a6cedd
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/molbar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/molbar/default.nix b/pkgs/development/python-modules/molbar/default.nix
index 8096a9a2212d..943a16ac3c5a 100644
--- a/pkgs/development/python-modules/molbar/default.nix
+++ b/pkgs/development/python-modules/molbar/default.nix
@@ -21,12 +21,12 @@
 
 buildPythonPackage rec {
   pname = "MolBar";
-  version = "1.1.1";
+  version = "1.1.3";
 
   src = fetchgit {
     url = "https://git.rwth-aachen.de/bannwarthlab/molbar";
     rev = "release_v${version}";
-    hash = "sha256-AFp2x8gil6nbZbgTZmuv+QAMImUMryyCc1by9U/ukYE=";
+    hash = "sha256-wHvsj1/BJpfbSKEB7Fk8PkH6laN/VMKoluZo+4bprlo=";
   };
 
   pyproject = true;
