From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rangehttpserver: 1.3.3 -> 1.4.0
Date: Wed, 28 Aug 2024 03:29:10 +0000
Message-ID: <337852.patch.ff2fd9480f22@nixpkgs.nixlore.dev>
In-Reply-To: <337852@nixpkgs.nixlore.dev>
References: <337852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337852/commits/ff2fd9480f22fe5d526b2b21c7bf3f737dcbbdc0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rangehttpserver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rangehttpserver/default.nix b/pkgs/development/python-modules/rangehttpserver/default.nix
index a357f2138052..9317045da4de 100644
--- a/pkgs/development/python-modules/rangehttpserver/default.nix
+++ b/pkgs/development/python-modules/rangehttpserver/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "rangehttpserver";
-  version = "1.3.3";
+  version = "1.4.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "danvk";
     repo = "RangeHTTPServer";
     rev = "refs/tags/${version}";
-    hash = "sha256-ZXEbis37QO8t05JQ2qQQf5rkUSxq3DwzR3khAJkZ5W0=";
+    hash = "sha256-wvGJ5wHYLb7wJUGgurkdRTABV6kTH7/GXzXgpd0Ypbc=";
   };
 
   nativeBuildInputs = [ setuptools ];
