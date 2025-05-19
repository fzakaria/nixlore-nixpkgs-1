From: "cy" <cy@cy7.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.rtl8821au: unstable-2024-03-16 -> unstable-2025-04-08
Date: Mon, 19 May 2025 07:27:10 +0000
Message-ID: <408630.patch.32b668e0307a@nixpkgs.nixlore.dev>
In-Reply-To: <408630@nixpkgs.nixlore.dev>
References: <408630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408630/commits/32b668e0307a8d4b110babd68bfb5ed2eed72311
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/morrownr/8821au-20210708/compare/168ac48174067e17ffb9f8b15ab802f37447dacc...b90b76d30709fb82705cbc2e295a7dde9372a0a8
(cherry picked from commit 9fecdecb866fc9aeb97047ff8c3815a8848055bc)
---
 pkgs/os-specific/linux/rtl8821au/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8821au/default.nix b/pkgs/os-specific/linux/rtl8821au/default.nix
index dacc0d1a357f..092663d7a5a1 100644
--- a/pkgs/os-specific/linux/rtl8821au/default.nix
+++ b/pkgs/os-specific/linux/rtl8821au/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "rtl8821au";
-  version = "${kernel.version}-unstable-2024-03-16";
+  version = "${kernel.version}-unstable-2025-04-08";
 
   src = fetchFromGitHub {
     owner = "morrownr";
     repo = "8821au-20210708";
-    rev = "168ac48174067e17ffb9f8b15ab802f37447dacc";
-    hash = "sha256-eB9RCoU5jg5fgZkfcef9fsQ6tyD8gTPD+wYcR6PbWNw=";
+    rev = "b90b76d30709fb82705cbc2e295a7dde9372a0a8";
+    hash = "sha256-rS7UXey2x00Dn9E2l5nRiVElYNKMRjIYDa+qDCGt5ac=";
   };
 
   nativeBuildInputs = [
