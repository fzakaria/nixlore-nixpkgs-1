From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switcheroo: 2.2.0 -> 2.3.1
Date: Tue, 11 Feb 2025 07:57:30 +0000
Message-ID: <381099.patch.5a36ad8f7b8a@nixpkgs.nixlore.dev>
In-Reply-To: <381099@nixpkgs.nixlore.dev>
References: <381099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381099/commits/5a36ad8f7b8a5dcc86dbce8dedba0dbedd7e2fc9
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/adhami3310/Switcheroo/-/releases
---
 pkgs/by-name/sw/switcheroo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/switcheroo/package.nix b/pkgs/by-name/sw/switcheroo/package.nix
index 601e2c322bde..2d8e096226a4 100644
--- a/pkgs/by-name/sw/switcheroo/package.nix
+++ b/pkgs/by-name/sw/switcheroo/package.nix
@@ -21,19 +21,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "switcheroo";
-  version = "2.2.0";
+  version = "2.3.1";
 
   src = fetchFromGitLab {
     owner = "adhami3310";
     repo = "Switcheroo";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-AwecOA8HWGimhQyCEG3Z3hhwa9RVWssykUXsdvqqs9U=";
+    hash = "sha256-IFhoofbEUW0AXXtVN5r5i1CJx8t4dW8dNcqWbVMeB4g=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     src = finalAttrs.src;
     name = "switcheroo-${finalAttrs.version}";
-    hash = "sha256-Ose1gx6vwKZCdtMDkyM9Y+f6wt7VDKTI3Wc7kep1428=";
+    hash = "sha256-dbbO2o3Bpez6gwxHs32V1FyNMZgWLy47bnVOrxaso5Y=";
   };
 
   nativeBuildInputs = [
