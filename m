From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-bootstrap-tools-cross: add powerpc64-unknown-linux-gnuabielfv1
Date: Wed, 25 Jun 2025 16:30:39 +0000
Message-ID: <419955.patch.cc3b6f2d9160@nixpkgs.nixlore.dev>
In-Reply-To: <419955@nixpkgs.nixlore.dev>
References: <419955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419955/commits/cc3b6f2d9160794ea69220860ba7673fa1300b83
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools-cross.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
index 5b2c4e0089c5..09e29f081b39 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
@@ -32,7 +32,8 @@ lib.mapAttrs (n: make) (
     mipsel-unknown-linux-gnu = mipsel-linux-gnu;
     mips64el-unknown-linux-gnuabin32 = mips64el-linux-gnuabin32;
     mips64el-unknown-linux-gnuabi64 = mips64el-linux-gnuabi64;
-    powerpc64-unknown-linux-gnuabielfv2 = ppc64;
+    powerpc64-unknown-linux-gnuabielfv1 = ppc64-elfv1;
+    powerpc64-unknown-linux-gnuabielfv2 = ppc64-elfv2;
     powerpc64le-unknown-linux-gnu = powernv;
     riscv64-unknown-linux-gnu = riscv64;
     s390x-unknown-linux-gnu = s390x;
