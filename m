From: "Andrey Albershteyn" <andrey.albershteyn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfstests: 2022.09.04 -> 2024.12.01
Date: Mon, 13 Jan 2025 11:47:07 +0000
Message-ID: <373420.patch.9d958256bd4c@nixpkgs.nixlore.dev>
In-Reply-To: <373420@nixpkgs.nixlore.dev>
References: <373420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373420/commits/9d958256bd4cdec085d185d1f474a5a0fd2cf69c
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/xfstests/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/xfstests/default.nix b/pkgs/tools/misc/xfstests/default.nix
index 11fb3f5b7045..ec41bff5dd6c 100644
--- a/pkgs/tools/misc/xfstests/default.nix
+++ b/pkgs/tools/misc/xfstests/default.nix
@@ -5,12 +5,12 @@
 
 stdenv.mkDerivation rec {
   pname = "xfstests";
-  version = "2022.09.04";
+  version = "2024.12.01";
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git";
     rev = "v${version}";
-    sha256 = "sha256-hPFoqNmB8pewvBN1nzVMkTrMHCo0xc8tmmIODaiDeRw=";
+    sha256 = "sha256-96zuvPPSRbFL/G5Q1y3lqf4IiTT/E/jbf0iCzWNNpSk=";
   };
 
   nativeBuildInputs = [
