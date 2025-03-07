From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] liblapin: use sfml_2
Date: Fri, 07 Mar 2025 00:25:14 +0000
Message-ID: <387764.patch.6a6ff481cae4@nixpkgs.nixlore.dev>
In-Reply-To: <387764@nixpkgs.nixlore.dev>
References: <387764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387764/commits/6a6ff481cae402c58f2ff691be45026fa016917f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblapin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liblapin/package.nix b/pkgs/by-name/li/liblapin/package.nix
index 5f232058a049..b9139cd1e826 100644
--- a/pkgs/by-name/li/liblapin/package.nix
+++ b/pkgs/by-name/li/liblapin/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  sfml,
+  sfml_2,
   libffcall,
   libusb-compat-0_1,
   libudev-zero,
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
   '';
 
   buildInputs = [
-    sfml
+    sfml_2
     libffcall
     libusb-compat-0_1
     libudev-zero
