From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.cufflinks: format with nixfmt
Date: Mon, 20 May 2024 15:16:03 +0000
Message-ID: <313159.patch.dbfa5b3135c2@nixpkgs.nixlore.dev>
In-Reply-To: <313159@nixpkgs.nixlore.dev>
References: <313159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313159/commits/dbfa5b3135c2f229104f5a7383b7afbc85c67384
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cufflinks/default.nix      | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/cufflinks/default.nix b/pkgs/development/python-modules/cufflinks/default.nix
index 4884c2e584bc..5f804e5da527 100644
--- a/pkgs/development/python-modules/cufflinks/default.nix
+++ b/pkgs/development/python-modules/cufflinks/default.nix
@@ -1,14 +1,17 @@
-{ lib, buildPythonPackage, fetchPypi
-, chart-studio
-, colorlover
-, ipython
-, ipywidgets
-, pytest
-, nose
-, numpy
-, pandas
-, six
-, statsmodels
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  chart-studio,
+  colorlover,
+  ipython,
+  ipywidgets,
+  pytest,
+  nose,
+  numpy,
+  pandas,
+  six,
+  statsmodels,
 }:
 
 buildPythonPackage rec {
@@ -32,7 +35,10 @@ buildPythonPackage rec {
     statsmodels
   ];
 
-  nativeCheckInputs = [ pytest nose ];
+  nativeCheckInputs = [
+    pytest
+    nose
+  ];
 
   # ignore tests which are incompatible with pandas>=1.0
   # https://github.com/santosjorge/cufflinks/issues/236
