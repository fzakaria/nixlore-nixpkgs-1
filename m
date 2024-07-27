From: "Kyle Hendricks" <kyle-github@mail.hendricks.nu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gasket: 1.0-18-unstable-2023-09-05 -> 1.0-18-unstable-2024-04-25
Date: Sat, 27 Jul 2024 11:45:24 +0000
Message-ID: <330392.patch.85213416e8ae@nixpkgs.nixlore.dev>
In-Reply-To: <330392@nixpkgs.nixlore.dev>
References: <330392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330392/commits/85213416e8ae73387811bee257f7f5cff8da66be
X-GitHub-Login: kylehendricks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/gasket-driver/compare/09385d..5815ee

Fixes building on kernels >= 6.8
---
 pkgs/os-specific/linux/gasket/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/gasket/default.nix b/pkgs/os-specific/linux/gasket/default.nix
index e8df9acf8e4b..a25bbeee4033 100644
--- a/pkgs/os-specific/linux/gasket/default.nix
+++ b/pkgs/os-specific/linux/gasket/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gasket";
-  version = "1.0-18-unstable-2023-09-05";
+  version = "1.0-18-unstable-2024-04-25";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "gasket-driver";
-    rev = "09385d485812088e04a98a6e1227bf92663e0b59";
-    sha256 = "fcnqCBh04e+w8g079JyuyY2RPu34M+/X+Q8ObE+42i4=";
+    rev = "5815ee3908a46a415aac616ac7b9aedcb98a504c";
+    sha256 = "O17+msok1fY5tdX1DvqYVw6plkUDF25i8sqwd6mxYf8=";
   };
 
   makeFlags = kernel.makeFlags ++ [
