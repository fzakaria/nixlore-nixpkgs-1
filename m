From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.fingerprints: 1.1.0 -> 1.2.3
Date: Thu, 01 Feb 2024 20:30:47 +0000
Message-ID: <285626.patch.b337d5873e47@nixpkgs.nixlore.dev>
In-Reply-To: <285626@nixpkgs.nixlore.dev>
References: <285626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285626/commits/b337d5873e4765211c5b541be31a9a27d66e3fc5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/alephdata/fingerprints/compare/1.1.0...1.2.3
---
 pkgs/development/python-modules/fingerprints/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fingerprints/default.nix b/pkgs/development/python-modules/fingerprints/default.nix
index 00c2efe7e3f3..d056e41fe1e0 100644
--- a/pkgs/development/python-modules/fingerprints/default.nix
+++ b/pkgs/development/python-modules/fingerprints/default.nix
@@ -6,14 +6,14 @@
 }:
 buildPythonPackage rec {
   pname = "fingerprints";
-  version = "1.1.0";
+  version = "1.2.3";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "alephdata";
     repo = "fingerprints";
     rev = version;
-    hash = "sha256-rptBM08dvivfglPvl3PZd9V/7u2SHbJ/BxfVHNGMt3A=";
+    hash = "sha256-U2UslCy1OagVTtllCKsEBX4zI/qIczbxs2Cxzy+/Xys=";
   };
 
   propagatedBuildInputs = [
