From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pysc2: remove enum34
Date: Thu, 24 Oct 2024 16:22:43 +0000
Message-ID: <350968.patch.3112c84d815b@nixpkgs.nixlore.dev>
In-Reply-To: <350968@nixpkgs.nixlore.dev>
References: <350968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350968/commits/3112c84d815b91ff3d2732434b81479c4f7ee235
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enum34 is removed by patch
---
 pkgs/development/python-modules/pysc2/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysc2/default.nix b/pkgs/development/python-modules/pysc2/default.nix
index 667ba0390323..54a79bff3909 100644
--- a/pkgs/development/python-modules/pysc2/default.nix
+++ b/pkgs/development/python-modules/pysc2/default.nix
@@ -3,7 +3,6 @@
   lib,
   fetchFromGitHub,
   absl-py,
-  enum34,
   future,
   mock,
   mpyq,
@@ -40,7 +39,6 @@ buildPythonPackage {
 
   propagatedBuildInputs = [
     absl-py
-    enum34
     future
     mock
     mpyq
