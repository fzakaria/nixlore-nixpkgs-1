From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python312Packages.asteroid-filterbanks: remove deprecated codecov dependency
Date: Thu, 24 Oct 2024 06:02:15 +0000
Message-ID: <350862.patch.578349bcd863@nixpkgs.nixlore.dev>
In-Reply-To: <350862@nixpkgs.nixlore.dev>
References: <350862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350862/commits/578349bcd86346b6d5aa8b0a027acf6cd4a38fdd
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/asteroid-filterbanks/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/asteroid-filterbanks/default.nix b/pkgs/development/python-modules/asteroid-filterbanks/default.nix
index 9c4181642175..e7dc0cba9798 100644
--- a/pkgs/development/python-modules/asteroid-filterbanks/default.nix
+++ b/pkgs/development/python-modules/asteroid-filterbanks/default.nix
@@ -5,7 +5,6 @@
   setuptools,
   wheel,
   black,
-  codecov,
   coverage,
   librosa,
   numpy,
@@ -34,7 +33,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     black
-    codecov
     coverage
     librosa
     numpy
