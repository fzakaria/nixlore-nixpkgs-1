From: "April John" <aprl@acab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tuxedo-drivers: 4.12.1 -> 4.12.2
Date: Wed, 23 Apr 2025 16:07:02 +0000
Message-ID: <401169.patch.5a9c9a4be0a7@nixpkgs.nixlore.dev>
In-Reply-To: <401169@nixpkgs.nixlore.dev>
References: <401169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401169/commits/5a9c9a4be0a7acfc1f144b0539fbc4c9ed0c3afc
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tuxedo-drivers/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index 9ddf1fc3763f..c0d5e560a970 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -6,19 +6,19 @@
   kernelModuleMakeFlags,
   kmod,
   pahole,
-  gitUpdater
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tuxedo-drivers-${kernel.version}";
-  version = "4.12.1";
+  version = "4.12.2";
 
   src = fetchFromGitLab {
     group = "tuxedocomputers";
     owner = "development/packages";
     repo = "tuxedo-drivers";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ZsfPs8VvvgguyNLSVi6n5hs0OzNwiK3bkooQ267mKtA=";
+    hash = "sha256-tVpuyZGpJJqv9Ilwjxvi9zN9MwwRI2CjjKFReCmXsEA=";
   };
 
   buildInputs = [ pahole ];
