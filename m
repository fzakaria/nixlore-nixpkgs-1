From: "Albert Safin" <xzfcpw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xpointerbarrier: 20.07 -> 23.08
Date: Sat, 27 Apr 2024 17:44:28 +0000
Message-ID: <307275.patch.bb01cabd74e6@nixpkgs.nixlore.dev>
In-Reply-To: <307275@nixpkgs.nixlore.dev>
References: <307275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307275/commits/bb01cabd74e6067ec00a9cfc1a9a57a339fad7b8
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpointerbarrier/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xp/xpointerbarrier/package.nix b/pkgs/by-name/xp/xpointerbarrier/package.nix
index 2665ceadc26c..06dc1c64b790 100644
--- a/pkgs/by-name/xp/xpointerbarrier/package.nix
+++ b/pkgs/by-name/xp/xpointerbarrier/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xpointerbarrier";
-  version = "20.07";
+  version = "23.08";
 
   src = fetchurl {
     url = "https://www.uninformativ.de/git/xpointerbarrier/archives/xpointerbarrier-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-V1sNAQjsPVSjJ2nhCSdZqZQA78pjUE0z3IU4+I85CpI=";
+    hash = "sha256-d0PcZ4z8JgN4ncPUGeJZwIV5vB7M0Jo7o1/L6mrJtUc=";
   };
 
   nativeBuildInputs = [ pkg-config ];
