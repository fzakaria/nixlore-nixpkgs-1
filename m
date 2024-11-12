From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ndstool: 2.1.2 -> 2.3.1
Date: Tue, 12 Nov 2024 02:56:35 +0000
Message-ID: <355329.patch.576d95005ba7@nixpkgs.nixlore.dev>
In-Reply-To: <355329@nixpkgs.nixlore.dev>
References: <355329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355329/commits/576d95005ba7ada604fa401ca4588a8fe3bceb98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nd/ndstool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nd/ndstool/package.nix b/pkgs/by-name/nd/ndstool/package.nix
index 6bbc5f50d644..6a61ff825ff2 100644
--- a/pkgs/by-name/nd/ndstool/package.nix
+++ b/pkgs/by-name/nd/ndstool/package.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ndstool";
-  version = "2.1.2";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "devkitPro";
     repo = "ndstool";
     rev = "v${version}";
-    sha256 = "0isnm0is5k6dgi2n2c3mysyr5hpwikp5g0s3ix7ms928z04l8ccm";
+    sha256 = "sha256-121xEmbt1WBR1wi4RLw9/iLHqkpyXImXKiCNnLCYnJs=";
   };
 
   nativeBuildInputs = [ autoconf automake ];
