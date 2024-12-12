From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wdt: 1.27.1612021-unstable-2024-11-14 -> 1.27.1612021-unstable-2024-12-06
Date: Thu, 12 Dec 2024 12:01:24 +0000
Message-ID: <364568.patch.fb625a622003@nixpkgs.nixlore.dev>
In-Reply-To: <364568@nixpkgs.nixlore.dev>
References: <364568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364568/commits/fb625a62200385a58fe4a964d6ee5dcb02a2247c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wd/wdt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wd/wdt/package.nix b/pkgs/by-name/wd/wdt/package.nix
index 0a7671a6725f..62f4759f87fe 100644
--- a/pkgs/by-name/wd/wdt/package.nix
+++ b/pkgs/by-name/wd/wdt/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "wdt";
-  version = "1.27.1612021-unstable-2024-11-14";
+  version = "1.27.1612021-unstable-2024-12-06";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "wdt";
-    rev = "52acd2a7f4e822143662181d8cb2db98c0d72fa7";
-    sha256 = "sha256-jPXAmB4E3TWJ+Np4WAxqnJM7AES5gt84NBqZFO1gJwc=";
+    rev = "7e56c871be706cc96df48be7c4017bff7c6fc7c8";
+    sha256 = "sha256-mvfJUiOI7Cre90hIaBJcmfTbTV5M+Hf+p6VKNYEc5WU=";
   };
 
   nativeBuildInputs = [ cmake ];
