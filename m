From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.zipstream-ng: 1.7.1 -> 1.8.0
Date: Sat, 02 Nov 2024 13:46:12 +0000
Message-ID: <353125.patch.43be78d4808f@nixpkgs.nixlore.dev>
In-Reply-To: <353125@nixpkgs.nixlore.dev>
References: <353125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353125/commits/43be78d4808ff9e58c9aec5d6f6f2af2269fdabd
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pR0Ps/zipstream-ng/compare/refs/tags/v1.7.1...v1.8.0

Changelog: https://github.com/pR0Ps/zipstream-ng/blob/v1.8.0/CHANGELOG.md
---
 pkgs/development/python-modules/zipstream-ng/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zipstream-ng/default.nix b/pkgs/development/python-modules/zipstream-ng/default.nix
index b8f054c27840..6bd4b0860e19 100644
--- a/pkgs/development/python-modules/zipstream-ng/default.nix
+++ b/pkgs/development/python-modules/zipstream-ng/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "zipstream-ng";
-  version = "1.7.1";
+  version = "1.8.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "pR0Ps";
     repo = "zipstream-ng";
     rev = "refs/tags/v${version}";
-    hash = "sha256-BYQse+DlyLUH9CofRfGrPUZjP7E8AP/wpirvJmSRfow=";
+    hash = "sha256-mmPxzml+gaVg2IQ/Gql+3ru0hHosbyX4WjLCMxD/MJw=";
   };
 
   pythonImportsCheck = [ "zipstream" ];
