From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aiohttp-session: 2.12.0 -> 2.12.1
Date: Thu, 26 Sep 2024 03:45:01 +0000
Message-ID: <344560.patch.45791789e72d@nixpkgs.nixlore.dev>
In-Reply-To: <344560@nixpkgs.nixlore.dev>
References: <344560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344560/commits/45791789e72d600db1d4d061cff2346963dd88c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohttp-session/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-session/default.nix b/pkgs/development/python-modules/aiohttp-session/default.nix
index d52634972165..78d044573bcd 100644
--- a/pkgs/development/python-modules/aiohttp-session/default.nix
+++ b/pkgs/development/python-modules/aiohttp-session/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "aiohttp-session";
-  version = "2.12.0";
+  version = "2.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiohttp-session";
-    rev = "v${version}";
-    hash = "sha256-7MNah4OIQnoxLoZkLOdeu5uCwSyPMhc6Wsht8dFconc=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-mGWtHo/+jdCmv3TmUUv42hWSiLzPiP5ytB25pVyvZig=";
   };
 
   build-system = [ setuptools ];
