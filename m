From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/27] python3Packages.three-merge: remove dontUseSetuptoolsCheck specification
Date: Wed, 19 Feb 2025 21:59:05 +0000
Message-ID: <383487.patch.86cc66b5564c@nixpkgs.nixlore.dev>
In-Reply-To: <383487@nixpkgs.nixlore.dev>
References: <383487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383487/commits/86cc66b5564cd44e3015489ccb891766e5cbbe51
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptooolsCheckHooks has been removed.
---
 pkgs/development/python-modules/three-merge/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/three-merge/default.nix b/pkgs/development/python-modules/three-merge/default.nix
index e20e1aea09ac..62d2892a48a4 100644
--- a/pkgs/development/python-modules/three-merge/default.nix
+++ b/pkgs/development/python-modules/three-merge/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ diff-match-patch ];
 
-  dontUseSetuptoolsCheck = true;
-
   pythonImportsCheck = [ "three_merge" ];
 
   meta = with lib; {
