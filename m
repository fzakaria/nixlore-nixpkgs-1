From: "bolives-hax" <125610892+bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add s390x to make-bootstrap-tools-cross.nix
Date: Tue, 16 Jul 2024 18:35:40 +0000
Message-ID: <327715.patch.59dabc0d1058@nixpkgs.nixlore.dev>
In-Reply-To: <327715@nixpkgs.nixlore.dev>
References: <327715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327715/commits/59dabc0d1058c3cb86f3819914544d0ad2884b8a
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools-cross.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
index f58e807f3903..8984cdf23c6c 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
@@ -28,6 +28,7 @@ in lib.mapAttrs (n: make) (with lib.systems.examples; {
   powerpc64-unknown-linux-gnuabielfv2 = ppc64;
   powerpc64le-unknown-linux-gnu = powernv;
   riscv64-unknown-linux-gnu = riscv64;
+  s390x-unknown-linux-gnu = s390x;
 
   # musl
   aarch64-unknown-linux-musl = aarch64-multiplatform-musl;
