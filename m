From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.motmetrics: 1.4.0-unstable-20240130 -> 1.4.0-unstable-2025-01-14
Date: Sat, 22 Mar 2025 20:36:25 +0000
Message-ID: <392194.patch.855397a775c0@nixpkgs.nixlore.dev>
In-Reply-To: <392194@nixpkgs.nixlore.dev>
References: <392194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392194/commits/855397a775c0211d419818f38923db6078fb6534
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to fix tests build as NumPy 2.0 removed `np.asfarray` in favor
of `np.asarray
---
 pkgs/development/python-modules/motmetrics/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/motmetrics/default.nix b/pkgs/development/python-modules/motmetrics/default.nix
index 235ab9fffb4b..e6b6fb35ef15 100644
--- a/pkgs/development/python-modules/motmetrics/default.nix
+++ b/pkgs/development/python-modules/motmetrics/default.nix
@@ -19,15 +19,15 @@
 
 buildPythonPackage {
   pname = "motmetrics";
-  version = "1.4.0-unstable-20240130";
+  version = "1.4.0-unstable-2025-01-14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cheind";
     repo = "py-motmetrics";
     # latest release is not compatible with pandas 2.0
-    rev = "7210fcce0be1b76c96a62f6fe4ddbc90d944eacb";
-    hash = "sha256-7LKLHXWgW4QpivAgzvWl6qEG0auVvpiZ6bfDViCKsFY=";
+    rev = "c199b3e853d589af4b6a7d88f5bcc8b8802fc434";
+    hash = "sha256-DJ82nioW3jdIVo1B623BE8bBhVa1oMzYIkhhit4Z4dg=";
   };
 
   nativeBuildInputs = [ setuptools ];
