From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.proton-keyring-linux: 0.1.0 -> 0.2.0
Date: Thu, 28 Nov 2024 15:51:42 +0000
Message-ID: <359877.patch.0e5cc7f03299@nixpkgs.nixlore.dev>
In-Reply-To: <359877@nixpkgs.nixlore.dev>
References: <359877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359877/commits/0e5cc7f03299149843c410dec8b18d1076eb2baf
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the package to the latest version.
---
 .../python-modules/proton-keyring-linux/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/proton-keyring-linux/default.nix b/pkgs/development/python-modules/proton-keyring-linux/default.nix
index 56bd41fea4a6..40a354ec31f4 100644
--- a/pkgs/development/python-modules/proton-keyring-linux/default.nix
+++ b/pkgs/development/python-modules/proton-keyring-linux/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "proton-keyring-linux";
-  version = "0.1.0";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "python-proton-keyring-linux";
     rev = "refs/tags/v${version}";
-    hash = "sha256-feIgRC0U7d96gFcmHqRF3/8k/bsxlPJs1/K+ki7uXys=";
+    hash = "sha256-wT+0S3dGanLwqRrpCooAwy/RDyZDn1aEdJ7eWvwVfiY=";
   };
 
   build-system = [ setuptools ];
