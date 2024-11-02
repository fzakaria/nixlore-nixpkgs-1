From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.xmltodict: 0.13.0 -> 0.14.2
Date: Sat, 02 Nov 2024 14:08:16 +0000
Message-ID: <353132.patch.bc5e61862de8@nixpkgs.nixlore.dev>
In-Reply-To: <353132@nixpkgs.nixlore.dev>
References: <353132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353132/commits/bc5e61862de8969776c2acbaba4cf3071cf71c73
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/martinblech/xmltodict/compare/v0.13.0...v0.14.2
---
 pkgs/development/python-modules/xmltodict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xmltodict/default.nix b/pkgs/development/python-modules/xmltodict/default.nix
index 0000eea5f405..f22f7030ceec 100644
--- a/pkgs/development/python-modules/xmltodict/default.nix
+++ b/pkgs/development/python-modules/xmltodict/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "xmltodict";
-  version = "0.13.0";
+  version = "0.14.2";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-NBWVpIjj4BqFqdiRHYkS/ZIu3l/sxNzkN+tLbI0DflY=";
+    hash = "sha256-IB58KLshDjdJmdHd5jgpI6sO0ail+u7OSKtSW3gQpVM=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
