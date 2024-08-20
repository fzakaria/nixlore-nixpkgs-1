From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] linux-firmware: 20240709 -> 20240811
Date: Tue, 20 Aug 2024 03:59:14 +0000
Message-ID: <335981.patch.be2751daf952@nixpkgs.nixlore.dev>
In-Reply-To: <335981@nixpkgs.nixlore.dev>
References: <335981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335981/commits/be2751daf952676b1a6ab43b3e62d6d1f5cfc7a4
X-GitHub-Login: master-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 10714388b1a7d0f7fb4fb987764cf588aa431ec9)
---
 pkgs/os-specific/linux/firmware/linux-firmware/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/linux-firmware/default.nix b/pkgs/os-specific/linux/firmware/linux-firmware/default.nix
index f106f77626e5..0e8a42c2f2c5 100644
--- a/pkgs/os-specific/linux/firmware/linux-firmware/default.nix
+++ b/pkgs/os-specific/linux/firmware/linux-firmware/default.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "linux-firmware";
-  version = "20240709";
+  version = "20240811";
 
   src = fetchzip {
     url = "https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/snapshot/linux-firmware-${version}.tar.gz";
-    hash = "sha256-BopPZDVQMmhLo9qTpozIea2amaZNQvwhgEIcpKMPAKs=";
+    hash = "sha256-sfQIXXBU5oIDmTpWExDc0drO8QH9lBL8opPO3mSk98E=";
   };
 
   nativeBuildInputs = [
