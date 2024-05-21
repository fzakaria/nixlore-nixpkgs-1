From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.pycron: format with nixfmt
Date: Tue, 21 May 2024 00:05:24 +0000
Message-ID: <313262.patch.150d2b9c76bf@nixpkgs.nixlore.dev>
In-Reply-To: <313262@nixpkgs.nixlore.dev>
References: <313262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313262/commits/150d2b9c76bf3442ceddbdbca234f340ad0e99a9
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycron/default.nix         | 23 ++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pycron/default.nix b/pkgs/development/python-modules/pycron/default.nix
index 2e607b50dd74..437ba27bcfaa 100644
--- a/pkgs/development/python-modules/pycron/default.nix
+++ b/pkgs/development/python-modules/pycron/default.nix
@@ -1,5 +1,14 @@
-{ lib, buildPythonPackage, fetchFromGitHub, udatetime, pytz, pendulum, nose
-, delorean, coveralls, arrow
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  udatetime,
+  pytz,
+  pendulum,
+  nose,
+  delorean,
+  coveralls,
+  arrow,
 }:
 
 buildPythonPackage rec {
@@ -14,7 +23,15 @@ buildPythonPackage rec {
     sha256 = "12hkqrdfg3jbqkmck8i00ssyaw1c4hhvdhjxkmh2gm9pd99z5bpv";
   };
 
-  nativeCheckInputs = [ arrow coveralls delorean nose pendulum pytz udatetime ];
+  nativeCheckInputs = [
+    arrow
+    coveralls
+    delorean
+    nose
+    pendulum
+    pytz
+    udatetime
+  ];
 
   checkPhase = ''
     nosetests
