From: "tklk" <hello@techknowlogick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flintlock: 0.8.0 -> 0.8.1
Date: Mon, 10 Feb 2025 16:03:33 +0000
Message-ID: <380928.patch.1ba6c7754fb6@nixpkgs.nixlore.dev>
In-Reply-To: <380928@nixpkgs.nixlore.dev>
References: <380928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380928/commits/1ba6c7754fb6278c15f9c68360e6bfa4b0381d14
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/weaveworks/flintlock/compare/v0.8.0...v0.8.1
---
 pkgs/by-name/fl/flintlock/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flintlock/package.nix b/pkgs/by-name/fl/flintlock/package.nix
index 8a2f29cfb4e5..dccfa5f33a5d 100644
--- a/pkgs/by-name/fl/flintlock/package.nix
+++ b/pkgs/by-name/fl/flintlock/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule rec {
   pname = "flintlock";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "weaveworks";
     repo = "flintlock";
     rev = "v${version}";
-    sha256 = "sha256-dBwuguOSIc4+cdxfW91kdyprayYu2m2WjBg3qBnVM98=";
+    sha256 = "sha256-Kbk94sqj0aPsVonPsiu8kbjhIOURB1kX9Lt3NURL+jk=";
   };
 
   vendorHash = "sha256-Iv1qHEQLgw6huCA/6PKNmm+dS2yHgOvY/oy2fKjwEpY=";
