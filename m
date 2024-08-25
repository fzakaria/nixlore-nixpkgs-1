From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python311Packages.hacking: reformat with nixfmt-rfc-style
Date: Sun, 25 Aug 2024 10:57:47 +0000
Message-ID: <337223.patch.234e59830181@nixpkgs.nixlore.dev>
In-Reply-To: <337223@nixpkgs.nixlore.dev>
References: <337223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337223/commits/234e59830181a43f26ccf95fefb28b2ee04694a9
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hacking/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hacking/default.nix b/pkgs/development/python-modules/hacking/default.nix
index 374721f60644..02690ec7b936 100644
--- a/pkgs/development/python-modules/hacking/default.nix
+++ b/pkgs/development/python-modules/hacking/default.nix
@@ -1,14 +1,14 @@
 {
   lib,
   buildPythonPackage,
+  ddt,
   fetchPypi,
-  pbr,
   flake8,
+  pbr,
+  pythonOlder,
+  setuptools,
   stestr,
-  ddt,
   testscenarios,
-  setuptools,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
