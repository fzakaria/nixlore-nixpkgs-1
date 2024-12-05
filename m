From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] python312Packages.ipyparallel: 8.8.0 -> 9.0.0
Date: Thu, 05 Dec 2024 14:28:20 +0000
Message-ID: <362093.patch.627cd82ba943@nixpkgs.nixlore.dev>
In-Reply-To: <362093@nixpkgs.nixlore.dev>
References: <362093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362093/commits/627cd82ba9435252351d96725ce0fad679509d8e
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ipython/ipyparallel/blob/9.0.0/docs/source/changelog.md
---
 pkgs/development/python-modules/ipyparallel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ipyparallel/default.nix b/pkgs/development/python-modules/ipyparallel/default.nix
index 90a1aa3971a6..e799b3c3e79f 100644
--- a/pkgs/development/python-modules/ipyparallel/default.nix
+++ b/pkgs/development/python-modules/ipyparallel/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "ipyparallel";
-  version = "8.8.0";
+  version = "9.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-JATVn4ajqqO9J79rV993e/9cE2PBxuYEA3WdFu1C3Hs=";
+    hash = "sha256-cGAcuvmhadNQ/+IsgtW73+bf5MTfAoNtmZDpxVm1vLY=";
   };
 
   # We do not need the jupyterlab build dependency, because we do not need to
