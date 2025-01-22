From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] python3Packages.soundfile: 0.12.1 -> 0.13.0
Date: Wed, 22 Jan 2025 11:44:24 +0000
Message-ID: <375797.patch.23a403c6aeb9@nixpkgs.nixlore.dev>
In-Reply-To: <375797@nixpkgs.nixlore.dev>
References: <375797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375797/commits/23a403c6aeb99df85a05ff9c67b239b3abb2ac76
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/soundfile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/soundfile/default.nix b/pkgs/development/python-modules/soundfile/default.nix
index 3e421ab2ac86..2628c3984f88 100644
--- a/pkgs/development/python-modules/soundfile/default.nix
+++ b/pkgs/development/python-modules/soundfile/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "soundfile";
-  version = "0.12.1";
+  version = "0.13.0";
   format = "setuptools";
   # https://github.com/bastibe/python-soundfile/issues/157
   disabled = isPyPy || stdenv.hostPlatform.isi686;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-6OEBeyzx3adnrvGdL9nuXr4H4FDUMPd6Cnxmugi4za4=";
+    hash = "sha256-6DOZ2L3n1zsRfDPWoeyFcTGDOPic5y9MPUV+l2h5g1U=";
   };
 
   patches = [ ./0001-Fix-build-on-linux-arm64.patch ];
