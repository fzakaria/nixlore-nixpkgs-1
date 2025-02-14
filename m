From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python313Packages.pyseventeentrack: 1.0.1 -> 1.0.2
Date: Fri, 14 Feb 2025 20:48:58 +0000
Message-ID: <382136.patch.2379040e8c24@nixpkgs.nixlore.dev>
In-Reply-To: <382136@nixpkgs.nixlore.dev>
References: <382136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382136/commits/2379040e8c247f18a04370f162442ea0cf2bbd90
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shaiu/pyseventeentrack/releases/tag/v1.0.2
---
 pkgs/development/python-modules/pyseventeentrack/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyseventeentrack/default.nix b/pkgs/development/python-modules/pyseventeentrack/default.nix
index 55fba001214c..0fcad12ddb9d 100644
--- a/pkgs/development/python-modules/pyseventeentrack/default.nix
+++ b/pkgs/development/python-modules/pyseventeentrack/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pyseventeentrack";
-  version = "1.0.1";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "shaiu";
     repo = "pyseventeentrack";
     tag = "v${version}";
-    hash = "sha256-AHFJu2z3UWBR6BzwdxAKl3wpqBnsyj8pn16z1rgFVpw=";
+    hash = "sha256-B/p+7wuXMtdOlIOySGQdtiiErcVD8DaVJPvSX4lPnos=";
   };
 
   build-system = [ poetry-core ];
