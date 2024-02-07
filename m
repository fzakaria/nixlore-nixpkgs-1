From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.wandb: obey #277994
Date: Wed, 07 Feb 2024 00:26:09 +0000
Message-ID: <286848.patch.9614a44524d0@nixpkgs.nixlore.dev>
In-Reply-To: <286848@nixpkgs.nixlore.dev>
References: <286848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286848/commits/9614a44524d0f9ddd98822ed014e77fa420546cc
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/development/python-modules/wandb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 13936805122c..01cf8335824a 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -61,8 +61,8 @@ buildPythonPackage rec {
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
+    owner = "wandb";
+    repo = "wandb";
     rev = "refs/tags/v${version}";
     hash = "sha256-YIL/tBUTwt/bkEjlVTRmcWV3XL+l8GZ3TejkPSLcMlM=";
   };
