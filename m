From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.datapoint: 0.9.8 -> 0.9.9
Date: Mon, 12 Feb 2024 19:09:55 +0000
Message-ID: <288356.patch.84c889a16d4c@nixpkgs.nixlore.dev>
In-Reply-To: <288356@nixpkgs.nixlore.dev>
References: <288356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288356/commits/84c889a16d4c7c9b8504919c078bf4d621c689fe
X-GitHub-Login: fabaff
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
