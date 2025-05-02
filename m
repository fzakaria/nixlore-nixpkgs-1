From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dillo-plus: 3.3.0 -> 3.3.0-unstable-2025-01-18
Date: Fri, 02 May 2025 22:19:01 +0000
Message-ID: <403762.patch.4fc90629c26c@nixpkgs.nixlore.dev>
In-Reply-To: <403762@nixpkgs.nixlore.dev>
References: <403762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403762/commits/4fc90629c26cd77c7fcbecd1453768e5b669bcee
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build failure
---
 pkgs/by-name/di/dillo-plus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/dillo-plus/package.nix b/pkgs/by-name/di/dillo-plus/package.nix
index 8247cee5781f..e6032ba38c95 100644
--- a/pkgs/by-name/di/dillo-plus/package.nix
+++ b/pkgs/by-name/di/dillo-plus/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dillo-plus";
-  version = "3.3.0";
+  version = "3.3.0-unstable-2025-01-18";
 
   src = fetchFromGitHub {
     owner = "crossbowerbt";
     repo = "dillo-plus";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-NLerc1GXTdzuGVshXn7faK4vOu7wDVMiQNTljOF7OhA=";
+    rev = "7d093e6bddcb3338938ea5959844e62ff1f9b76f";
+    hash = "sha256-7DZ+Ruu1sb+yKHSigdFEVe0xkrsQXSQ2esPhujD3Qrc=";
   };
 
   nativeBuildInputs = [
