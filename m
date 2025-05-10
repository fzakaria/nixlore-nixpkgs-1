From: "Maya Doshi" <maya-doshi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] exactaudiocopy: 1.6.0 -> 1.8.0
Date: Sat, 10 May 2025 14:23:57 +0000
Message-ID: <405903.patch.4b575909053f@nixpkgs.nixlore.dev>
In-Reply-To: <405903@nixpkgs.nixlore.dev>
References: <405903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405903/commits/4b575909053f04f1db99b5b864d1a72f6fa41374
X-GitHub-Login: maya-doshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exactaudiocopy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exactaudiocopy/package.nix b/pkgs/by-name/ex/exactaudiocopy/package.nix
index ad4ab754c934..f4740b86bf12 100644
--- a/pkgs/by-name/ex/exactaudiocopy/package.nix
+++ b/pkgs/by-name/ex/exactaudiocopy/package.nix
@@ -13,11 +13,11 @@
 
 let
   pname = "exact-audio-copy";
-  version = "1.6.0";
+  version = "1.8.0";
 
   eac_exe = fetchurl {
     url = "http://www.exactaudiocopy.de/eac-${lib.versions.majorMinor version}.exe";
-    sha256 = "8291d33104ebab2619ba8d85744083e241330a286f5bd7d54c7b0eb08f2b84c1";
+    sha256 = "205530cfbfdff82343858f38b0e709e586051fb8900ecd513d7992a3c1ef031b";
   };
 
   cygwin = fetchurl {
