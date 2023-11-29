From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.podman: 4.7.0 -> 4.8.0
Date: Wed, 29 Nov 2023 09:58:02 +0000
Message-ID: <270886.patch.f8dd4aca87ad@nixpkgs.nixlore.dev>
In-Reply-To: <270886@nixpkgs.nixlore.dev>
References: <270886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270886/commits/f8dd4aca87adbec199f5f8c92bf325254fd733d7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/containers/podman-py/compare/refs/tags/v4.7.0...v4.8.0

Changelog: https://github.com/containers/podman-py/releases/tag/v4.8.0
---
 pkgs/development/python-modules/podman/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/podman/default.nix b/pkgs/development/python-modules/podman/default.nix
index 4541cac8b14e..b3ba05351ea2 100644
--- a/pkgs/development/python-modules/podman/default.nix
+++ b/pkgs/development/python-modules/podman/default.nix
@@ -7,15 +7,15 @@
 , pyxdg
 , requests
 , requests-mock
+, rich
 , setuptools
 , tomli
 , urllib3
-, wheel
 }:
 
 buildPythonPackage rec {
   pname = "podman";
-  version = "4.7.0";
+  version = "4.8.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -24,17 +24,17 @@ buildPythonPackage rec {
     owner = "containers";
     repo = "podman-py";
     rev = "refs/tags/v${version}";
-    hash = "sha256-0p3o1pTqD5Y2JmyLcGS/OCb3HmRu5iqeFqoPlwAkNfY=";
+    hash = "sha256-lw8ZW1Uh6pbL5Z15NBBgKFm1143rEyFdecBHsSwBYVo=";
   };
 
   nativeBuildInputs = [
     setuptools
-    wheel
   ];
 
   propagatedBuildInputs = [
     pyxdg
     requests
+    rich
     tomli
     urllib3
   ];
