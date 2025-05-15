From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcftools: 0.1.16 -> 0.1.17
Date: Thu, 15 May 2025 02:30:59 +0000
Message-ID: <407230.patch.f84957f1919f@nixpkgs.nixlore.dev>
In-Reply-To: <407230@nixpkgs.nixlore.dev>
References: <407230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407230/commits/f84957f1919fa0ec91f9c486a1d4066100526e60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcftools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vc/vcftools/package.nix b/pkgs/by-name/vc/vcftools/package.nix
index 41924c9db0e6..edd1fa4e5a7f 100644
--- a/pkgs/by-name/vc/vcftools/package.nix
+++ b/pkgs/by-name/vc/vcftools/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vcftools";
-  version = "0.1.16";
+  version = "0.1.17";
 
   src = fetchFromGitHub {
     repo = "vcftools";
     owner = "vcftools";
     rev = "v${version}";
-    sha256 = "0msb09d2cnm8rlpg8bsc1lhjddvp3kf3i9dsj1qs4qgsdlzhxkyx";
+    sha256 = "sha256-IiePgDpaL/6XOpQsOn90clB6ST7F/37sztmHrC7Ysbw=";
   };
 
   nativeBuildInputs = [
