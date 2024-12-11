From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spyder: 6.0.2 -> 6.0.3
Date: Wed, 11 Dec 2024 08:59:40 +0000
Message-ID: <364180.patch.20f64b67bc16@nixpkgs.nixlore.dev>
In-Reply-To: <364180@nixpkgs.nixlore.dev>
References: <364180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364180/commits/20f64b67bc1624204a3f455be6bdfe8bb24df02e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/spyder-ide/spyder/blob/master/CHANGELOG.md
---
 pkgs/development/python-modules/spyder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
index dfd9a79aeb38..e9a7a59d230b 100644
--- a/pkgs/development/python-modules/spyder/default.nix
+++ b/pkgs/development/python-modules/spyder/default.nix
@@ -55,12 +55,12 @@
 
 buildPythonPackage rec {
   pname = "spyder";
-  version = "6.0.2";
+  version = "6.0.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-mPUrAYFn3k5NQrsk7B2aPFnkAxKSKC4I97DnFPK1pvM=";
+    hash = "sha256-g4cyG5OQ180K9NzPRO/yH3CY5kQDS/g+fp5qCa/YDA8=";
   };
 
   patches = [ ./dont-clear-pythonpath.patch ];
