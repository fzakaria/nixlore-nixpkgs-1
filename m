From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.beziers: 0.5.0 -> 0.6.0
Date: Fri, 26 Jul 2024 06:26:55 +0000
Message-ID: <330084.patch.2da100fd0be2@nixpkgs.nixlore.dev>
In-Reply-To: <330084@nixpkgs.nixlore.dev>
References: <330084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330084/commits/2da100fd0be2b260e1623e29cf6df0ccfe87bb4b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beziers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/beziers/default.nix b/pkgs/development/python-modules/beziers/default.nix
index d668d34ac6ff..2af89a69c9fd 100644
--- a/pkgs/development/python-modules/beziers/default.nix
+++ b/pkgs/development/python-modules/beziers/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "beziers";
-  version = "0.5.0";
+  version = "0.6.0";
   format = "setuptools";
 
   # PyPI doesn't have a proper source tarball, fetch from Github instead
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "simoncozens";
     repo = "beziers.py";
     rev = "v${version}";
-    hash = "sha256-4014u7s47Tfdpa2Q9hKAoHg7Ebcs1/DVW5TpEmoh2bc=";
+    hash = "sha256-NjmWsRz/NPPwXPbiSaOeKJMrYmSyNTt5ikONyAljgvM=";
   };
 
   propagatedBuildInputs = [ pyclipper ];
