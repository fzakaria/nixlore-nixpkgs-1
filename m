From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.letpot: 0.3.0 -> 0.4.0
Date: Sat, 01 Feb 2025 08:52:11 +0000
Message-ID: <378473.patch.7100e493206b@nixpkgs.nixlore.dev>
In-Reply-To: <378473@nixpkgs.nixlore.dev>
References: <378473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378473/commits/7100e493206b39a27a87137f2b75a8bcad3013cf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jpelgrom/python-letpot/compare/refs/tags/v0.3.0...v0.4.0

Changelog: https://github.com/jpelgrom/python-letpot/releases/tag/v0.4.0
---
 pkgs/development/python-modules/letpot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/letpot/default.nix b/pkgs/development/python-modules/letpot/default.nix
index 24cab45a1968..a69123619c19 100644
--- a/pkgs/development/python-modules/letpot/default.nix
+++ b/pkgs/development/python-modules/letpot/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "letpot";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jpelgrom";
     repo = "python-letpot";
     tag = "v${version}";
-    hash = "sha256-OFLQ0DV7roqUlm6zJWAzMRpcmAi/oco8lEHbmfqNaVs=";
+    hash = "sha256-ScguCgShoZ+qSfw558kqodpcpyPGy9HU6c2qAVOQb+c=";
   };
 
   build-system = [ poetry-core ];
