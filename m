From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.angrop: remove progressbar dependency
Date: Wed, 12 Mar 2025 19:08:23 +0000
Message-ID: <389318.patch.2af7c649197a@nixpkgs.nixlore.dev>
In-Reply-To: <389318@nixpkgs.nixlore.dev>
References: <389318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389318/commits/2af7c649197adfd86ee49f0bb5321f8c9ba18b83
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/angrop/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/angrop/default.nix b/pkgs/development/python-modules/angrop/default.nix
index 58c5efab8d76..d65d3060a0cb 100644
--- a/pkgs/development/python-modules/angrop/default.nix
+++ b/pkgs/development/python-modules/angrop/default.nix
@@ -3,7 +3,6 @@
   angr,
   buildPythonPackage,
   fetchFromGitHub,
-  progressbar,
   pythonOlder,
   setuptools,
   tqdm,
@@ -27,7 +26,6 @@ buildPythonPackage rec {
 
   dependencies = [
     angr
-    progressbar
     tqdm
   ];
 
