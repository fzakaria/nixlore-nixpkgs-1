From: "Andrej Alberstejn" <andrey.albershteyn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfstests: 2023.05.14 -> 2024.12.01
Date: Mon, 13 Jan 2025 14:24:38 +0000
Message-ID: <373464.patch.420676d52c19@nixpkgs.nixlore.dev>
In-Reply-To: <373464@nixpkgs.nixlore.dev>
References: <373464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373464/commits/420676d52c1998b6c86223e5a9419fc67193d01f
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfstests/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfstests/package.nix b/pkgs/by-name/xf/xfstests/package.nix
index 6e3fa6fdb484..a9c347720937 100644
--- a/pkgs/by-name/xf/xfstests/package.nix
+++ b/pkgs/by-name/xf/xfstests/package.nix
@@ -34,11 +34,11 @@
 
 stdenv.mkDerivation rec {
   pname = "xfstests";
-  version = "2023.05.14";
+  version = "2024.12.01";
 
   src = fetchzip {
     url = "https://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git/snapshot/xfstests-dev-v${version}.tar.gz";
-    hash = "sha256-yyjY9Q3eUH+q+o15zFUjOcNz1HpXPCwdcxWXoycOx98=";
+    hash = "sha256-96zuvPPSRbFL/G5Q1y3lqf4IiTT/E/jbf0iCzWNNpSk=";
   };
 
   nativeBuildInputs = [
