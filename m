From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rt-tests: 2.7 -> 2.8
Date: Thu, 12 Dec 2024 13:03:41 +0000
Message-ID: <364589.patch.b6498d18f9eb@nixpkgs.nixlore.dev>
In-Reply-To: <364589@nixpkgs.nixlore.dev>
References: <364589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364589/commits/b6498d18f9ebe95235ab038254ebc7adb6aea8d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rt-tests/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rt/rt-tests/package.nix b/pkgs/by-name/rt/rt-tests/package.nix
index 8bc5d3b47f39..692763c6d74a 100644
--- a/pkgs/by-name/rt/rt-tests/package.nix
+++ b/pkgs/by-name/rt/rt-tests/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "rt-tests";
-  version = "2.7";
+  version = "2.8";
 
   src = fetchurl {
     url = "https://git.kernel.org/pub/scm/utils/rt-tests/rt-tests.git/snapshot/${pname}-${version}.tar.gz";
-    sha256 = "sha256-1kfLmB1RPO8Hd7o8tROSyVBWchchc+AGPuOUlM2hR8g=";
+    sha256 = "sha256-iBpd7K9VpvUH5wXBKypyQl8NAHN3Om5/PcoJ8RH37mI=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
