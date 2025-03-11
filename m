From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] python313Packages.pyheos: 1.0.2 -> 1.0.3
Date: Tue, 11 Mar 2025 17:24:16 +0000
Message-ID: <389025.patch.0035c6da25b8@nixpkgs.nixlore.dev>
In-Reply-To: <389025@nixpkgs.nixlore.dev>
References: <389025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389025/commits/0035c6da25b8ab00e5e4184a67a1af67b0a37471
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/andrewsayre/pyheos/compare/refs/tags/1.0.2...1.0.3

Changelog: https://github.com/andrewsayre/pyheos/releases/tag/1.0.3
---
 pkgs/development/python-modules/pyheos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyheos/default.nix b/pkgs/development/python-modules/pyheos/default.nix
index ac4c6a91232f..1989faadbb51 100644
--- a/pkgs/development/python-modules/pyheos/default.nix
+++ b/pkgs/development/python-modules/pyheos/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyheos";
-  version = "1.0.2";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andrewsayre";
     repo = "pyheos";
     tag = version;
-    hash = "sha256-1JybtE5wweuIgZ8eFUX9XYPji7FzxbRFPKy75Fp1nw0=";
+    hash = "sha256-1Jv1889RSjuediG5RGRcNdr1OmlOhpzqodgjnNmE2RY=";
   };
 
   build-system = [ setuptools ];
