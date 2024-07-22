From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audible-cli: 0.3.1 -> 0.3.2b3
Date: Mon, 22 Jul 2024 23:23:31 +0000
Message-ID: <329273.patch.c8f24cd1d573@nixpkgs.nixlore.dev>
In-Reply-To: <329273@nixpkgs.nixlore.dev>
References: <329273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329273/commits/c8f24cd1d573dae087e30f2508dfba09f4feeef9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audible-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/audible-cli/package.nix b/pkgs/by-name/au/audible-cli/package.nix
index b0026fef4641..b210d3c82678 100644
--- a/pkgs/by-name/au/audible-cli/package.nix
+++ b/pkgs/by-name/au/audible-cli/package.nix
@@ -2,14 +2,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "audible-cli";
-  version = "0.3.1";
+  version = "0.3.2b3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mkb79";
     repo = "audible-cli";
     rev = "refs/tags/v${version}";
-    hash = "sha256-AYL7lcYYY7gK12Id94aHRWRlCiznnF4r+lpI5VFpAWY=";
+    hash = "sha256-gGHluJWDAE4pm0QHIx6RDHIOG1d/LGk2k2CR+OQJrWg=";
   };
 
   nativeBuildInputs = with python3Packages; [
