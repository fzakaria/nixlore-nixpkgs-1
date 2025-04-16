From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] make-bootstrap-tools-cross: add loongarch64-unknown-linux-gnu
Date: Wed, 16 Apr 2025 10:56:58 +0000
Message-ID: <399167.patch.409f9c9acc81@nixpkgs.nixlore.dev>
In-Reply-To: <399167@nixpkgs.nixlore.dev>
References: <399167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399167/commits/409f9c9acc8166fa73d12a5c0e380df53bd9c5e8
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools-cross.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
index 694d90d970e3..03003b20dc0c 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
@@ -36,6 +36,7 @@ lib.mapAttrs (n: make) (
     powerpc64le-unknown-linux-gnu = powernv;
     riscv64-unknown-linux-gnu = riscv64;
     s390x-unknown-linux-gnu = s390x;
+    loongarch64-unknown-linux-gnu = loongarch64-linux;
 
     # musl
     aarch64-unknown-linux-musl = aarch64-multiplatform-musl;
