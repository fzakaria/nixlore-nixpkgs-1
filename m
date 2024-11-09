From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mygpoclient: fix package name
Date: Sat, 09 Nov 2024 13:20:24 +0000
Message-ID: <354764.patch.bf5220e0254c@nixpkgs.nixlore.dev>
In-Reply-To: <354764@nixpkgs.nixlore.dev>
References: <354764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354764/commits/bf5220e0254c589de5b65e32c393a4d74d764437
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typo in the package's name.
---
 pkgs/development/python-modules/mygpoclient/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mygpoclient/default.nix b/pkgs/development/python-modules/mygpoclient/default.nix
index 8205ba66befe..badf6d899708 100644
--- a/pkgs/development/python-modules/mygpoclient/default.nix
+++ b/pkgs/development/python-modules/mygpoclient/default.nix
@@ -8,7 +8,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "mypgoclient";
+  pname = "mygpoclient";
   version = "1.9";
   pyproject = true;
 
