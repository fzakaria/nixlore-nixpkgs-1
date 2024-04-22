From: "Martin Wimpress" <martin@wimpress.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mwprocapture: fix incorrect hash
Date: Mon, 22 Apr 2024 15:57:44 +0000
Message-ID: <306040.patch.6a004d78df8d@nixpkgs.nixlore.dev>
In-Reply-To: <306040@nixpkgs.nixlore.dev>
References: <306040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306040/commits/6a004d78df8d87ceef3e0ba51bb035854f924fcd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mwprocapture 1.3.0.4390 driver has been republished by Magewell without a version change.

(cherry picked from commit 6c309c37abc0def6877310d044f4c6822b2fc8f2)
---
 pkgs/os-specific/linux/mwprocapture/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/mwprocapture/default.nix b/pkgs/os-specific/linux/mwprocapture/default.nix
index a90a8716cca9..2b4628762f10 100644
--- a/pkgs/os-specific/linux/mwprocapture/default.nix
+++ b/pkgs/os-specific/linux/mwprocapture/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://www.magewell.com/files/drivers/ProCaptureForLinux_${subVersion}.tar.gz";
-    sha256 = "sha256-HOVAR9auc8ulENPLoI0scdCMZoSbDYkTaCLgZoFG7eU=";
+    sha256 = "sha256-a2cU7PYQh1KR5eeMhMNx2Sc3HHd7QvCG9+BoJyVPp1Y=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
