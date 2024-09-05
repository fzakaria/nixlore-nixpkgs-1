From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.nuitka: remove ccache dependency
Date: Thu, 05 Sep 2024 13:59:11 +0000
Message-ID: <339804.patch.ea697233d10f@nixpkgs.nixlore.dev>
In-Reply-To: <339804@nixpkgs.nixlore.dev>
References: <339804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339804/commits/ea697233d10fa8edd33ebb9da507f0370134cf4d
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nuitka/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
index cce4467e73e5..45e7fa77eb03 100644
--- a/pkgs/development/python-modules/nuitka/default.nix
+++ b/pkgs/development/python-modules/nuitka/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  ccache,
   fetchFromGitHub,
   isPyPy,
   ordered-set,
@@ -27,7 +26,6 @@ buildPythonPackage rec {
     setuptools
     wheel
   ];
-  nativeCheckInputs = [ ccache ];
 
   dependencies = [
     ordered-set
