From: "Zev Isert" <dev@zevisert.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dive: 0.13.0 -> 0.13.1
Date: Mon, 31 Mar 2025 21:14:35 +0000
Message-ID: <395017.patch.bc96c6b8729f@nixpkgs.nixlore.dev>
In-Reply-To: <395017@nixpkgs.nixlore.dev>
References: <395017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395017/commits/bc96c6b8729fba3b2d86947ffe5c92f7f8c56683
X-GitHub-Login: zevisert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dive/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/dive/package.nix b/pkgs/by-name/di/dive/package.nix
index cccb45755f5d..1feb042f3e59 100644
--- a/pkgs/by-name/di/dive/package.nix
+++ b/pkgs/by-name/di/dive/package.nix
@@ -10,16 +10,16 @@
 }:
 buildGoModule rec {
   pname = "dive";
-  version = "0.13.0";
+  version = "0.13.1";
 
   src = fetchFromGitHub {
     owner = "wagoodman";
     repo = "dive";
     rev = "v${version}";
-    hash = "sha256-kVFXidcvSlYi+aD+3yEPYy1Esm0bl02ioX1DmO0L1Hs=";
+    hash = "sha256-PXimdEgcPS1QQbhkaI2a55EIyWMIZTwRWj0Wx81nqcQ=";
   };
 
-  vendorHash = "sha256-9lNtKpfGDVE3U0ZX0QcaCJrqCxoubvWqR26IvSKkImM=";
+  vendorHash = "sha256-egsFnnHZMPRTJeFw6uByE9OJH06zqKRTvQi9XhegbDI=";
 
   nativeBuildInputs = [ pkg-config ];
 
