From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathematica: bump llvm
Date: Tue, 04 Feb 2025 06:24:14 +0000
Message-ID: <379273.patch.ec79f214670e@nixpkgs.nixlore.dev>
In-Reply-To: <379273@nixpkgs.nixlore.dev>
References: <379273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379273/commits/ec79f214670ebb88387b84fab96a4df7552c9a23
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/mathematica/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
index c734e891f39c..2efd952995bd 100644
--- a/pkgs/applications/science/math/mathematica/generic.nix
+++ b/pkgs/applications/science/math/mathematica/generic.nix
@@ -32,7 +32,7 @@
   libuuid,
   libxkbcommon,
   libxml2,
-  llvmPackages_12,
+  llvmPackages_13,
   matio,
   mpfr,
   ncurses,
@@ -102,7 +102,7 @@ stdenv.mkDerivation {
       libuuid
       libxkbcommon
       libxml2
-      llvmPackages_12.libllvm.lib
+      llvmPackages_13.libllvm.lib
       matio
       mpfr
       ncurses
