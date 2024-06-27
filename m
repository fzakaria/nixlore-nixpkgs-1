From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.adguardhome: 0.6.3 -> 0.7.0
Date: Thu, 27 Jun 2024 08:32:27 +0000
Message-ID: <322847.patch.7bdd2ba1367d@nixpkgs.nixlore.dev>
In-Reply-To: <322847@nixpkgs.nixlore.dev>
References: <322847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322847/commits/7bdd2ba1367d4ebe4a1379e64140e8a48b58b293
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frenck/python-adguardhome/compare/refs/tags/v0.6.3...v0.7.0

Changelog: https://github.com/frenck/python-adguardhome/releases/tag/v0.7.0
---
 pkgs/development/python-modules/adguardhome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adguardhome/default.nix b/pkgs/development/python-modules/adguardhome/default.nix
index 5dbaefc3db99..564ae172affd 100644
--- a/pkgs/development/python-modules/adguardhome/default.nix
+++ b/pkgs/development/python-modules/adguardhome/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "adguardhome";
-  version = "0.6.3";
+  version = "0.7.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.11";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "frenck";
     repo = "python-${pname}";
     rev = "refs/tags/v${version}";
-    hash = "sha256-V8SsWsGYmUhR9/yV6BZBK1UjYGHlDrXrF8nt0eZbTnI=";
+    hash = "sha256-n55G6ulKcgSSrgPk70D52OO9fp3WURlcRhJQUKrZ1Nk=";
   };
 
   postPatch = ''
