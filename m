From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.chevron: 0.13.1 -> 0.14.0-unstable-2021-03-21
Date: Fri, 21 Mar 2025 14:33:18 +0000
Message-ID: <391879.patch.cb9a1850f8ab@nixpkgs.nixlore.dev>
In-Reply-To: <391879@nixpkgs.nixlore.dev>
References: <391879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391879/commits/cb9a1850f8abc0df64482c8b155960b34afa4668
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v0.13.1 is from 2018, but there have been a few changes until 2021. This
had been released on pypi as 0.14.0, but never been tagged on GitHub.
---
 pkgs/development/python-modules/chevron/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/chevron/default.nix b/pkgs/development/python-modules/chevron/default.nix
index 3a178e38c786..999101057b2a 100644
--- a/pkgs/development/python-modules/chevron/default.nix
+++ b/pkgs/development/python-modules/chevron/default.nix
@@ -7,15 +7,15 @@
 
 buildPythonPackage {
   pname = "chevron";
-  version = "0.13.1";
+  version = "0.14.0-unstable-2021-03-21";
   format = "setuptools";
 
   # No tests available in the PyPI tarball
   src = fetchFromGitHub {
     owner = "noahmorrison";
     repo = "chevron";
-    rev = "0.13.1";
-    sha256 = "0l1ik8dvi6bgyb3ym0w4ii9dh25nzy0x4yawf4zbcyvvcb6af470";
+    rev = "5e1c12827b7fc3db30cb3b24cae9a7ee3092822b";
+    sha256 = "sha256-44cxkliJJ+IozmhS4ekbb+pCa7tcUuX9tRNYTK0mC+w=";
   };
 
   checkPhase = ''
