From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywebcopy: 7.0.2 -> 7.1
Date: Thu, 22 May 2025 02:36:09 +0000
Message-ID: <409619.patch.7042c1b2f06e@nixpkgs.nixlore.dev>
In-Reply-To: <409619@nixpkgs.nixlore.dev>
References: <409619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409619/commits/7042c1b2f06e3e637f4b7785eb6a62fc8704bfaa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywebcopy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pywebcopy/default.nix b/pkgs/development/python-modules/pywebcopy/default.nix
index b8065204a811..62c907a0cbc8 100644
--- a/pkgs/development/python-modules/pywebcopy/default.nix
+++ b/pkgs/development/python-modules/pywebcopy/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "pywebcopy";
-  version = "7.0.2";
+  version = "7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rajatomar788";
     repo = "pywebcopy";
-    rev = "v${version}";
-    hash = "sha256-XTPk3doF9dqImsLtTB03YKMWLzQrJpJtjNXe+691rZo=";
+    tag = version;
+    hash = "sha256-ee8uGg4PU1uch8cyiU7QfvdYFUVDz7obq9oC8fKkf1s=";
   };
 
   build-system = [ setuptools ];
