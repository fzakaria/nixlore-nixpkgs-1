From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.taxi: 6.2.0 -> 6.3.1
Date: Sat, 02 Nov 2024 15:55:12 +0000
Message-ID: <353155.patch.5ed2ec9d1bfd@nixpkgs.nixlore.dev>
In-Reply-To: <353155@nixpkgs.nixlore.dev>
References: <353155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353155/commits/5ed2ec9d1bfd65c4afd4affb0dd6a430ccea1c27
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sephii/taxi/compare/6.2.0...6.3.1
---
 pkgs/development/python-modules/taxi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/taxi/default.nix b/pkgs/development/python-modules/taxi/default.nix
index 92a389512cad..6b7523b30174 100644
--- a/pkgs/development/python-modules/taxi/default.nix
+++ b/pkgs/development/python-modules/taxi/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "taxi";
-  version = "6.2.0";
+  version = "6.3.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "sephii";
     repo = "taxi";
     rev = version;
-    hash = "sha256-wtLlO/W+39kTPjb2U6c54bxWxAQB7CxGxBh8gur+RCQ=";
+    hash = "sha256-QB88RpgzrQy7DGeRdMHC2SV5Esp/r5LZtlaY5C8vJxw=";
   };
 
   propagatedBuildInputs = [
