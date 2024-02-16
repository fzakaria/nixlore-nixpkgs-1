From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python311Packages.datapoint: 0.9.8 -> 0.9.9
Date: Fri, 16 Feb 2024 20:46:36 +0000
Message-ID: <289376.patch.19ebae0ddda4@nixpkgs.nixlore.dev>
In-Reply-To: <289376@nixpkgs.nixlore.dev>
References: <289376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289376/commits/19ebae0ddda4ffbb588d60be6ef4e865eda5c7df
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ejep/datapoint-python/compare/v0.9.8...v0.9.9
---
 pkgs/development/python-modules/datapoint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datapoint/default.nix b/pkgs/development/python-modules/datapoint/default.nix
index e93651be1625..4142198bd36f 100644
--- a/pkgs/development/python-modules/datapoint/default.nix
+++ b/pkgs/development/python-modules/datapoint/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "datapoint";
-  version = "0.9.8";
+  version = "0.9.9";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "ejep";
     repo = "datapoint-python";
     rev = "v${version}";
-    hash = "sha256-YC8KFTv6lnCqMfDw1LSova7XBgmKbR3TpPDAAbH9imw=";
+    hash = "sha256-zUvwfBwJe8SaB96/Jz7Qeanz1mHmLVp2JW9qkR2dRnY=";
   };
 
   propagatedBuildInputs = [
