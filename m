From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.litestar-htmx: 0.4.1 -> 0.5.0
Date: Wed, 18 Jun 2025 07:13:41 +0000
Message-ID: <417761.patch.dfdf44c7a015@nixpkgs.nixlore.dev>
In-Reply-To: <417761@nixpkgs.nixlore.dev>
References: <417761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417761/commits/dfdf44c7a0156af78b10c6589d2c504628cdc772
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/litestar-htmx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/litestar-htmx/default.nix b/pkgs/development/python-modules/litestar-htmx/default.nix
index 2eec220ce2c9..b23f0584c7ec 100644
--- a/pkgs/development/python-modules/litestar-htmx/default.nix
+++ b/pkgs/development/python-modules/litestar-htmx/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "litestar-htmx";
-  version = "0.4.1";
+  version = "0.5.0";
 
   src = fetchPypi {
     pname = "litestar_htmx";
     inherit version;
-    hash = "sha256-uiU3AI64zBi/yL7lzssoCSTHgYuxwGbXnq5LIhaWygg=";
+    hash = "sha256-4C0aOpIXLIdINfo+Z0nWWun8Ym0N9GcZSQoWKT4hRvs=";
   };
 
   pyproject = true;
