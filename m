From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pillow: 11.0.0 -> 11.1.0
Date: Sun, 05 Jan 2025 14:21:33 +0000
Message-ID: <371144.patch.036e109168a6@nixpkgs.nixlore.dev>
In-Reply-To: <371144@nixpkgs.nixlore.dev>
References: <371144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371144/commits/036e109168a63147487209d4c257797522ad2926
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pillow.readthedocs.io/en/stable/releasenotes/11.1.0.html
---
 pkgs/development/python-modules/pillow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index 944dbabbe2ee..4384c6ad2f27 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -43,14 +43,14 @@
 
 buildPythonPackage rec {
   pname = "pillow";
-  version = "11.0.0";
+  version = "11.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-pillow";
     repo = "pillow";
     tag = version;
-    hash = "sha256-vWNqzA2ZfJcWexXw790RgyYtP8WDtahoQIX16otCRnk=";
+    hash = "sha256-9tcukZIJMheVNBfpppjUcuhvRal7J59iQWgBqkEgJDk=";
   };
 
   build-system = [ setuptools ];
