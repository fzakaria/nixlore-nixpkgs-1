From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.cma: refactor
Date: Mon, 05 Aug 2024 23:37:53 +0000
Message-ID: <332598.patch.6f309f778c5e@nixpkgs.nixlore.dev>
In-Reply-To: <332598@nixpkgs.nixlore.dev>
References: <332598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332598/commits/6f309f778c5efb54481fde9daa2578f4f60614cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
---
 pkgs/development/python-modules/cma/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cma/default.nix b/pkgs/development/python-modules/cma/default.nix
index dba16cf50030..1d2dd4a8faef 100644
--- a/pkgs/development/python-modules/cma/default.nix
+++ b/pkgs/development/python-modules/cma/default.nix
@@ -5,7 +5,7 @@
   numpy,
   python,
   pythonOlder,
-  setuptools
+  setuptools,
 }:
 
 buildPythonPackage rec {
