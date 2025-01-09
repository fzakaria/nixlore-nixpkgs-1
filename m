From: "Philipp Arras" <c@philipp-arras.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wat: 0.4.3 -> 0.4.4
Date: Thu, 09 Jan 2025 10:33:25 +0000
Message-ID: <372334.patch.11b6f049cb47@nixpkgs.nixlore.dev>
In-Reply-To: <372334@nixpkgs.nixlore.dev>
References: <372334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372334/commits/11b6f049cb472c39f2a5c6a778b129b2ec6a709b
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wat/default.nix b/pkgs/development/python-modules/wat/default.nix
index 243f4aab3044..90e06dd619ce 100644
--- a/pkgs/development/python-modules/wat/default.nix
+++ b/pkgs/development/python-modules/wat/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "wat";
-  version = "0.4.3";
+  version = "0.4.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "igrek51";
     repo = "wat";
     rev = version;
-    hash = "sha256-AiCu62Kemlziv7whFmXwsumJSAFxLWPkwm4gFh1IGko=";
+    hash = "sha256-52ZqLOOWxm3BtF36i9PWnNiWKQi4xjXi8vVw8pXnaVU=";
   };
 
   build-system = [ setuptools ];
