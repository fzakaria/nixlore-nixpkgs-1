From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/84] python313Packages.pypglab: 0.0.3 -> 0.0.5
Date: Tue, 06 May 2025 14:22:25 +0000
Message-ID: <404653.patch.cbf435fc34ad@nixpkgs.nixlore.dev>
In-Reply-To: <404653@nixpkgs.nixlore.dev>
References: <404653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404653/commits/cbf435fc34ada9705c74c85e7feb1792d6531d32
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pglab-electronics/pypglab/compare/refs/tags/0.0.3...refs/tags/0.0.5
---
 pkgs/development/python-modules/pypglab/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypglab/default.nix b/pkgs/development/python-modules/pypglab/default.nix
index 12048ddc0a4d..44af3188b211 100644
--- a/pkgs/development/python-modules/pypglab/default.nix
+++ b/pkgs/development/python-modules/pypglab/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pypglab";
-  version = "0.0.3";
+  version = "0.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pglab-electronics";
     repo = "pypglab";
     tag = version;
-    hash = "sha256-b+o98DrTK1HBKvRfTjdJ1MkdUHEg/TaQZhoLR7URZ0c=";
+    hash = "sha256-nnLGFVV+aWkaE7RnAzLHji/tKxIiA9qJS/BUTv3KNeo=";
   };
 
   build-system = [ hatchling ];
