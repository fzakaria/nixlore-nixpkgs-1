From: =?utf-8?b?4punLTQ0MDcyOSBbc29waGllXQ==?= <sophie@999eagle.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyuv: remove disabled, it builds fine on python 3.12
Date: Thu, 11 Jul 2024 09:45:16 +0000
Message-ID: <326271.patch.dcd6d929fc42@nixpkgs.nixlore.dev>
In-Reply-To: <326271@nixpkgs.nixlore.dev>
References: <326271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326271/commits/dcd6d929fc42e978a7f57b0dba47ab2dc25d19a3
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyuv/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyuv/default.nix b/pkgs/development/python-modules/pyuv/default.nix
index 1437a87ff6f5..e32c6d1b3cf4 100644
--- a/pkgs/development/python-modules/pyuv/default.nix
+++ b/pkgs/development/python-modules/pyuv/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonAtLeast,
   fetchFromGitHub,
   fetchpatch,
   libuv,
@@ -11,7 +10,6 @@ buildPythonPackage rec {
   pname = "pyuv";
   version = "1.4.0";
   format = "setuptools";
-  disabled = pythonAtLeast "3.12";
 
   src = fetchFromGitHub {
     owner = "saghul";
