From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] make-bootstrap-tools-cross: add riscv64-unknown-linux-musl
Date: Wed, 14 May 2025 11:23:19 +0000
Message-ID: <406996.patch.51ddf3f26b51@nixpkgs.nixlore.dev>
In-Reply-To: <406996@nixpkgs.nixlore.dev>
References: <406996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406996/commits/51ddf3f26b511dde2e93ccb09a9a2ec5c7443f79
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools-cross.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
index 03003b20dc0c..5b2c4e0089c5 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
@@ -41,6 +41,7 @@ lib.mapAttrs (n: make) (
     # musl
     aarch64-unknown-linux-musl = aarch64-multiplatform-musl;
     armv6l-unknown-linux-musleabihf = muslpi;
+    riscv64-unknown-linux-musl = riscv64-musl;
     x86_64-unknown-linux-musl = musl64;
   }
 )
