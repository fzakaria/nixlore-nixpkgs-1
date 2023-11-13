From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python311Packages.pypitoken: 7.0.0 -> 7.0.1
Date: Mon, 13 Nov 2023 19:26:40 +0000
Message-ID: <267276.patch.410f12cfaf62@nixpkgs.nixlore.dev>
In-Reply-To: <267276@nixpkgs.nixlore.dev>
References: <267276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267276/commits/410f12cfaf6276f8018d1202b8cb46209d37f6ed
X-GitHub-Login: zilti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ewjoachim/pypitoken/compare/refs/tags/7.0.0...7.0.1

Changelog: https://github.com/ewjoachim/pypitoken/releases/tag/6.0.37.0.1
---
 pkgs/development/python-modules/pypitoken/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypitoken/default.nix b/pkgs/development/python-modules/pypitoken/default.nix
index 816afc262f90..59a3be31094c 100644
--- a/pkgs/development/python-modules/pypitoken/default.nix
+++ b/pkgs/development/python-modules/pypitoken/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pypitoken";
-  version = "7.0.0";
+  version = "7.0.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "ewjoachim";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-CjSENkk1VlzrCngwFoJuq31Iai60qTJXBGMoV5QkSsE=";
+    hash = "sha256-1SUR6reZywgFpSdD49E5PjEDNrlvsHH4TK6SkXStUws=";
   };
 
   postPatch = ''
