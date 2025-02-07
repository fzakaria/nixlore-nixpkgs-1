From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] python313Packages.pyezvizapi: fix pname
Date: Fri, 07 Feb 2025 20:09:24 +0000
Message-ID: <380183.patch.c2b636ffa8e8@nixpkgs.nixlore.dev>
In-Reply-To: <380183@nixpkgs.nixlore.dev>
References: <380183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380183/commits/c2b636ffa8e8f8451f39d316da77343981e848f6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyezvizapi/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyezvizapi/default.nix b/pkgs/development/python-modules/pyezvizapi/default.nix
index 16e19ddb27c4..51ade8376315 100644
--- a/pkgs/development/python-modules/pyezvizapi/default.nix
+++ b/pkgs/development/python-modules/pyezvizapi/default.nix
@@ -5,14 +5,13 @@
   paho-mqtt,
   pandas,
   pycryptodome,
-  pythonOlder,
   requests,
   setuptools,
   xmltodict,
 }:
 
 buildPythonPackage rec {
-  pname = "pyezviz";
+  pname = "pyezvizapi";
   version = "1.0.0.9";
   pyproject = true;
 
