From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.jsonformatter: 0.3.2 -> 0.3.4
Date: Fri, 22 Nov 2024 04:08:41 +0000
Message-ID: <358055.patch.983931612864@nixpkgs.nixlore.dev>
In-Reply-To: <358055@nixpkgs.nixlore.dev>
References: <358055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358055/commits/983931612864cb44f567aaed7190c3a6ef28ddc2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonformatter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonformatter/default.nix b/pkgs/development/python-modules/jsonformatter/default.nix
index 3fac9cadc97c..94200a889cce 100644
--- a/pkgs/development/python-modules/jsonformatter/default.nix
+++ b/pkgs/development/python-modules/jsonformatter/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "jsonformatter";
-  version = "0.3.2";
+  version = "0.3.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "MyColorfulDays";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-oK419J/MIxRT+1j/5Yklj1F+4d3wuMXR8IVqJAMKPNw=";
+    hash = "sha256-A+lsSBrm/64w7yMabmuAbRCLwUUdulGH3jB/DbYJ2QY=";
   };
 
   nativeBuildInputs = [ setuptools ];
