From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fastfetch: 2.20.0 -> 2.21.0
Date: Mon, 05 Aug 2024 11:53:57 +0000
Message-ID: <332464.patch.426a3fb50116@nixpkgs.nixlore.dev>
In-Reply-To: <332464@nixpkgs.nixlore.dev>
References: <332464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332464/commits/426a3fb50116aff2a9404aaa2a3ed5e849a10c86
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastfetch/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
index f8e72cba0d4f..917d746cb2c3 100644
--- a/pkgs/by-name/fa/fastfetch/package.nix
+++ b/pkgs/by-name/fa/fastfetch/package.nix
@@ -19,7 +19,6 @@
   libsepol,
   libxcb,
   makeBinaryWrapper,
-  networkmanager,
   nix-update-script,
   ocl-icd,
   opencl-headers,
@@ -48,13 +47,13 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "fastfetch";
-  version = "2.20.0";
+  version = "2.21.0";
 
   src = fetchFromGitHub {
     owner = "fastfetch-cli";
     repo = "fastfetch";
     rev = finalAttrs.version;
-    hash = "sha256-8N2BG9eTZpAvnc1wiG6p7GJSCPfZ+NTbz8kLGPRg5HU=";
+    hash = "sha256-1bWWwMzbzECWARhl3ULMVF5QhbvrV5ShVT382BnRGg8=";
   };
 
   outputs = [
@@ -88,7 +87,6 @@ stdenv'.mkDerivation (finalAttrs: {
       libpulseaudio
       libselinux
       libsepol
-      networkmanager
       ocl-icd
       opencl-headers
       util-linux
