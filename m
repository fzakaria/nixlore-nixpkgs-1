From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python313Packages.flasgger: 0.9.7.1 -> 0.9.7.1
Date: Mon, 27 Jan 2025 09:03:20 +0000
Message-ID: <377253.patch.662096498836@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/66209649883659e071b686d348de491774f57f23
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/flasgger/flasgger/compare/v0.9.7.1...v0.9.7.1
---
 pkgs/development/python-modules/flasgger/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flasgger/default.nix b/pkgs/development/python-modules/flasgger/default.nix
index 7d52055c8956..b7cb3821defc 100644
--- a/pkgs/development/python-modules/flasgger/default.nix
+++ b/pkgs/development/python-modules/flasgger/default.nix
@@ -18,13 +18,13 @@
 
 buildPythonPackage rec {
   pname = "flasgger";
-  version = "0.9.5";
+  version = "0.9.7.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "flasgger";
     repo = "flasgger";
-    rev = version;
+    rev = "v${version}";
     hash = "sha256-cYFMKZxpi69gVWqyZUltCL0ZwcfIABNsJKqAhN2TTSg=";
   };
 
