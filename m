From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ipython: 8.31.0 -> 8.32.0
Date: Sat, 15 Feb 2025 01:36:06 +0000
Message-ID: <382190.patch.ed810899551e@nixpkgs.nixlore.dev>
In-Reply-To: <382190@nixpkgs.nixlore.dev>
References: <382190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382190/commits/ed810899551e35da6ecf626f51e03576990e216d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ipython/ipython/blob/8.32.0/docs/source/whatsnew/version8.rst
---
 pkgs/development/python-modules/ipython/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ipython/default.nix b/pkgs/development/python-modules/ipython/default.nix
index b9e1c4d69b62..0b8e9977050e 100644
--- a/pkgs/development/python-modules/ipython/default.nix
+++ b/pkgs/development/python-modules/ipython/default.nix
@@ -43,13 +43,13 @@
 
 buildPythonPackage rec {
   pname = "ipython";
-  version = "8.31.0";
+  version = "8.32.0";
   pyproject = true;
   disabled = pythonOlder "3.10";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-tqInRga+xhZkBf8F5Uky7W5c/srKH8BfLKzee7B01ws=";
+    hash = "sha256-viyRiVsLnqe6SdM7I+IEDDUrM+tqUZzKfObgx0NEQlE=";
   };
 
   build-system = [ setuptools ];
