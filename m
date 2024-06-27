From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.bokeh: 3.4.1 -> 3.4.2
Date: Thu, 27 Jun 2024 19:00:13 +0000
Message-ID: <322983.patch.e84ff5527580@nixpkgs.nixlore.dev>
In-Reply-To: <322983@nixpkgs.nixlore.dev>
References: <322983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322983/commits/e84ff5527580aeb74d1052a8153bec3c1cbcdc23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bokeh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bokeh/default.nix b/pkgs/development/python-modules/bokeh/default.nix
index faffe2d1749e..38cc9e1a0f57 100644
--- a/pkgs/development/python-modules/bokeh/default.nix
+++ b/pkgs/development/python-modules/bokeh/default.nix
@@ -47,14 +47,14 @@
 buildPythonPackage rec {
   pname = "bokeh";
   # update together with panel which is not straightforward
-  version = "3.4.1";
+  version = "3.4.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-2CSWHkJlNnsHUM5YsH5WStC4PKZLM1UhzTQh6bnxDYk=";
+    hash = "sha256-oW1cwKu5PS0nDXD8NYUfPhuSCIFKmFpGeOC6XvLZzUI=";
   };
 
   src_test = fetchFromGitHub {
