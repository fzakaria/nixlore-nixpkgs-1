From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.life360: 7.0.0 -> 7.0.1
Date: Fri, 24 May 2024 19:49:49 +0000
Message-ID: <314358.patch.0e20d12d8c6c@nixpkgs.nixlore.dev>
In-Reply-To: <314358@nixpkgs.nixlore.dev>
References: <314358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314358/commits/0e20d12d8c6c217a3a00e6df08a240851f1177a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/life360/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/life360/default.nix b/pkgs/development/python-modules/life360/default.nix
index d8774ff34453..7e001e79b5f5 100644
--- a/pkgs/development/python-modules/life360/default.nix
+++ b/pkgs/development/python-modules/life360/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "life360";
-  version = "7.0.0";
+  version = "7.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "pnbruckner";
     repo = "life360";
     rev = "refs/tags/v${version}";
-    hash = "sha256-+fvzZ1IsPsXLTcfR7vrE4n1nF7CdvoL4BzDJMsDBZVY=";
+    hash = "sha256-GkCs479lXcnCvb5guxyc+ZuZdiH4n8uD2VbkC+yijgg=";
   };
 
   build-system = [ setuptools ];
