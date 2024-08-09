From: "Johannes Kirschbauer" <hsjobeki+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Apply suggestion
Date: Fri, 09 Aug 2024 13:28:39 +0000
Message-ID: <333450.patch.a829f76c70d3@nixpkgs.nixlore.dev>
In-Reply-To: <333450@nixpkgs.nixlore.dev>
References: <333450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333450/commits/a829f76c70d3c0e6ae70ac7134eba0f0944cbaf2
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/interpreters/python/python-packages-base.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index b06d59d2a90f..ca379b3b08af 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -81,7 +81,7 @@ let
   removePythonPrefix = lib.removePrefix namePrefix;
 
   /**
-    A function that takes a Python package and returns a new derivation that can be used as a Python module
+    A function that takes any derivation and returns a derivation that is a Python module like buildPythonPackage
 
     # Inputs
 
