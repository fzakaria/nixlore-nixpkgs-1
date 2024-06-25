From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.discovery30303: 0.2.1 -> 0.3.2
Date: Tue, 25 Jun 2024 09:58:40 +0000
Message-ID: <322362.patch.0f3d6c9b3ba9@nixpkgs.nixlore.dev>
In-Reply-To: <322362@nixpkgs.nixlore.dev>
References: <322362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322362/commits/0f3d6c9b3ba9a8298927ad2d3fdf61a488aa8b7e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/discovery30303/compare/0d0b0fdca1a98662dd2e6174d25853703bd6bf07...v0.3.2
---
 pkgs/development/python-modules/discovery30303/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/discovery30303/default.nix b/pkgs/development/python-modules/discovery30303/default.nix
index 823207a087af..20a8c1c1a2de 100644
--- a/pkgs/development/python-modules/discovery30303/default.nix
+++ b/pkgs/development/python-modules/discovery30303/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "discovery30303";
-  version = "0.2.1";
+  version = "0.3.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
