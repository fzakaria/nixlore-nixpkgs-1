From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.latex2mathml: 3.77.0 -> 3.78.0
Date: Mon, 05 May 2025 22:48:41 +0000
Message-ID: <404508.patch.fe667f70bc42@nixpkgs.nixlore.dev>
In-Reply-To: <404508@nixpkgs.nixlore.dev>
References: <404508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404508/commits/fe667f70bc428037627bac57d6598b258db60688
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/latex2mathml/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/latex2mathml/default.nix b/pkgs/development/python-modules/latex2mathml/default.nix
index 0cf23f39e3e9..a7efb6665205 100644
--- a/pkgs/development/python-modules/latex2mathml/default.nix
+++ b/pkgs/development/python-modules/latex2mathml/default.nix
@@ -11,16 +11,16 @@
 
 buildPythonPackage rec {
   pname = "latex2mathml";
-  version = "3.77.0";
+  version = "3.78.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "roniemartinez";
-    repo = pname;
-    rev = version;
-    hash = "sha256-DLdSFMsNA0gD6Iw0kn+0IrbvyI0VEGOpz0ZYD48nRkY=";
+    repo = "latex2mathml";
+    tag = version;
+    hash = "sha256-FB1VM2z9y17q+6/wv4oTrhe/rD2QzdAc0VMbFmcrIAw=";
   };
 
   build-system = [ poetry-core ];
