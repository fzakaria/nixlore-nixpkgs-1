From: "Red Penguin" <redpenguin777@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] display3d: 0.2.1 -> 0.2.2
Date: Sat, 15 Mar 2025 20:30:31 +0000
Message-ID: <390216.patch.92fa7c76f58e@nixpkgs.nixlore.dev>
In-Reply-To: <390216@nixpkgs.nixlore.dev>
References: <390216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390216/commits/92fa7c76f58ed76052b3cb7903729f4a4740cb13
X-GitHub-Login: renpenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/display3d/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/display3d/package.nix b/pkgs/by-name/di/display3d/package.nix
index 74efa2eedc3b..44998d2a5268 100644
--- a/pkgs/by-name/di/display3d/package.nix
+++ b/pkgs/by-name/di/display3d/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "display3d";
-  version = "0.2.1";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "renpenguin";
     repo = "display3d";
     tag = "v${version}";
-    hash = "sha256-WGcocX3WYtTleh2f3F0yi3KBAMo1/dtlfVy1pQVhWgw=";
+    hash = "sha256-dFfU80/1fhBz9/0fVZigo+nZx6Lj66OsP52oMDpS+BY=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-E4Ncg9OPlYGra794pPS9u9oyqep+k3Ser5ZxfV+uSRM=";
+  cargoHash = "sha256-eXpoWKYonNZQqqIFrxO4RnLLX1s1osaZxZt3gVTYd4o=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
