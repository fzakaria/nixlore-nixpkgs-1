From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] python313Packages.sharkiq: 1.0.2 -> 1.1.0
Date: Sat, 12 Apr 2025 15:05:56 +0000
Message-ID: <398160.patch.9ef1fe2f7e8a@nixpkgs.nixlore.dev>
In-Reply-To: <398160@nixpkgs.nixlore.dev>
References: <398160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398160/commits/9ef1fe2f7e8a2c1286f3e851178bb8bab8b49772
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/JeffResc/sharkiq/compare/refs/tags/v1.0.2...refs/tags/v1.1.0
---
 pkgs/development/python-modules/sharkiq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sharkiq/default.nix b/pkgs/development/python-modules/sharkiq/default.nix
index 210820060ab8..0e338a979482 100644
--- a/pkgs/development/python-modules/sharkiq/default.nix
+++ b/pkgs/development/python-modules/sharkiq/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "sharkiq";
-  version = "1.0.2";
+  version = "1.1.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "JeffResc";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-UG460uEv1U/KTuVEcXMZlVbK/7REFpotkUk4U7z7KpA=";
+    hash = "sha256-adSBFH5nGVPo7OBMak6rN5HA5uMKZCqnIVXBnR7REgQ=";
   };
 
   propagatedBuildInputs = [
